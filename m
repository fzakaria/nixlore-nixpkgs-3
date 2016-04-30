From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hipchat is missing libstdc++.so.6
Date: Sat, 30 Apr 2016 20:19:10 +0000
Message-ID: <15013.c215992526@nixpkgs.nixlore.dev>
In-Reply-To: <15013@nixpkgs.nixlore.dev>
References: <15013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15013#issuecomment-215992526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO you only need something like this:

``` diff
diff --git a/pkgs/applications/networking/instant-messengers/hipchat/default.nix b/pkgs/applications/networking/instant-messengers/hipchat/default.nix
index b57b339..e356740 100644
--- a/pkgs/applications/networking/instant-messengers/hipchat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/hipchat/default.nix
@@ -36,7 +36,7 @@ let
     xcbutilkeysyms
     systemd
     mesa_noglu
-  ] + ":${stdenv.cc.cc}/lib64";
+  ] + ":${stdenv.cc.cc.lib}/lib64";

   src =
     if stdenv.system == "x86_64-linux" then
```

If you spend a bit of time on it, you shouldn't have problem to fix the RPATHS to find what is needed.
