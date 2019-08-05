From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.fcitx-qt5: fix build
Date: Mon, 05 Aug 2019 13:22:03 +0000
Message-ID: <65571.c518231834@nixpkgs.nixlore.dev>
In-Reply-To: <65571@nixpkgs.nixlore.dev>
References: <65571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65571#issuecomment-518231834
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This build doesn't seem fixed for me, it still fails. When both `.out` and `.bin` are substituted it works fine though.

I've checked this PR out again locally and the build succeeds for me with
`nix-build -A libsForQt5.fcitx-qt5 --check`.

But on https://github.com/NixOS/nixpkgs/commit/525eaf407d4 it does appear broken again,
and that's pretty weird.

Adding another substitution did the trick though
```diff
diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-qt5.nix b/pkgs/tools/inputmethods/fcitx/fcitx-qt5.nix
index ad5b4669498..697c02ee6ab 100644
--- a/pkgs/tools/inputmethods/fcitx/fcitx-qt5.nix
+++ b/pkgs/tools/inputmethods/fcitx/fcitx-qt5.nix
@@ -23,7 +23,8 @@ mkDerivation rec {
 
   preInstall = ''
     substituteInPlace platforminputcontext/cmake_install.cmake \
-      --replace ${qtbase.bin} $out
+      --replace ${qtbase.bin} $out \
+      --replace ${qtbase.out} $out
     substituteInPlace quickphrase-editor/cmake_install.cmake \
       --replace ${fcitx} $out
   '';

```

I'd say it would be best if @teto corrects this or apply the above diff.
