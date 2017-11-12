From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 21:24:14 +0000
Message-ID: <31567.c343769025@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343769025
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did update the version in the derivation (that's why I put the `grep` line there in the shell excerpt, showing it's different from the one in the path, which is a date). Actually... okay, I'm really confused now. Changing the hash to an obviously incorrect one:
```diff
firefly@as ~/local/repos/nixpkgs
% vim pkgs/tools/misc/hexd/default.nix  # updating the hash to a dummy one
firefly@as ~/local/repos/nixpkgs
% nix-build -A hexd  # still prints the path to an old, cached build in the store!
/nix/store/2q8wasr5zxn1cfp9jpgrfy3nd8clrcvq-hexd-2017-11-12
firefly@as ~/local/repos/nixpkgs
% git diff
diff --git a/pkgs/tools/misc/hexd/default.nix b/pkgs/tools/misc/hexd/default.nix
index b080e23b..a3de5f62 100644
--- a/pkgs/tools/misc/hexd/default.nix
+++ b/pkgs/tools/misc/hexd/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner = "FireyFly";
     repo = "hexd";
     rev = "v${version}";
-    sha256 = "1lm0mj5c71id5kpqar8n44023s1kymb3q45nsz0hjh9v7p8libp0";
+    sha256 = "zzzzzzzzzzzzzzzzzzzzz4023s1kymb3q45nsz0hjh9v7p8libp0";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
```
I have no clue why the old, cached build is used here, now...

I tried building with `nix-build -v -A hexd`, and don't even see my derivation being evaluated, somehow... I redirected stderr of the above and the same for `xxd`, and this is how they differ:
```diff
% diff /tmp/xxd.build.err /tmp/hexd.build.err 
34,36d33
< evaluating file ‘/home/firefly/local/repos/nixpkgs/pkgs/tools/misc/xxd/default.nix’
< evaluating file ‘/home/firefly/local/repos/nixpkgs/pkgs/applications/editors/vim/default.nix’
< evaluating file ‘/home/firefly/local/repos/nixpkgs/pkgs/applications/editors/vim/common.nix’
95,96c92
< evaluating file ‘/home/firefly/local/repos/nixpkgs/pkgs/development/libraries/ncurses/default.nix’
< derivation is /nix/store/za3d6w6fi4w4pnkfl29mpbg8kvwzyicf-xxd-8.0.1257.drv
---
> derivation is /nix/store/qjwb50la23smwvmdb681yk90pk85586p-hexd-2017-11-12.drv
```
I'm expecting my `nixpkgs/pkgs/tools/misc/hexd/default.nix` to be evaluated here, surely? Or am I missing something silly here?
