From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 8.1 -> 10.0
Date: Sat, 01 Oct 2016 12:22:21 +0000
Message-ID: <19127.c250909636@nixpkgs.nixlore.dev>
In-Reply-To: <19127@nixpkgs.nixlore.dev>
References: <19127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19127#issuecomment-250909636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please enable the tests:

``` diff
diff --git a/pkgs/tools/filesystems/snapraid/default.nix b/pkgs/tools/filesystems/snapraid/default.nix
index fbc359e..3946d6f 100644
--- a/pkgs/tools/filesystems/snapraid/default.nix
+++ b/pkgs/tools/filesystems/snapraid/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "1mhs0gl285a5y2bw6k04lrnyg1pp2am7dfcsvg0w4vr5h2ag3p7p";
   };

+  doCheck = true;
+
   meta = {
     homepage = http://www.snapraid.it/;
     description = "A backup program for disk arrays";
```
