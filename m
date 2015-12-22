From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamviewer: fixes for 15.09
Date: Tue, 22 Dec 2015 19:57:21 +0000
Message-ID: <11872.c166715610@nixpkgs.nixlore.dev>
In-Reply-To: <11872@nixpkgs.nixlore.dev>
References: <11872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11872#issuecomment-166715610
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I diff `master` again a `release-15.09` branch with this PR applied, then I get the following differences:

```
$ git diff master -- pkgs/**/teamvi*
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 2c70d44..47130ca 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -5,7 +5,7 @@ let

   ld32 =
     if stdenv.system == "i686-linux" then "${stdenv.cc}/nix-support/dynamic-linker"
-    else if stdenv.system == "x86_64-linux" then "${stdenv.cc}/nix-support/dynamic-linker-m32"
+    else if stdenv.system == "x86_64-linux" then "${pkgsi686Linux.stdenv.cc}/nix-support/dynamic-linker"
     else abort "Unsupported architecture";
   ld64 = "${stdenv.cc}/nix-support/dynamic-linker";

@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     # There is a 64-bit package, but it has no differences apart from Debian dependencies.
     # Generic versioned packages (teamviewer_${version}_i386.tar.xz) are not available for some reason.
     url = "http://download.teamviewer.com/download/teamviewer_${version}_i386.deb";
-    sha256 = "1430dimcv69plpj0ad0wsn10k15x9fwlk6fiq7yz51qbcr5l9wk6";
+    sha256 = "0j4al1wns22aaxn78s1c99kxxvkffi8lpdqk780h0nx2g4vcj96n";
   };

   unpackPhase = ''
```

That doesn't seem right, no?
