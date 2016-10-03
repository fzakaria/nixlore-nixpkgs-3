From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] lxqt-common: Do not preserve mode when copying files to home direcotry
Date: Mon, 03 Oct 2016 22:26:26 +0000
Message-ID: <19212.patch.4a3c05b920c3@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212/commits/4a3c05b920c3a83fc90721e5a7cbfda47c3f388d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/core/lxqt-common/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/lxqt/core/lxqt-common/default.nix b/pkgs/desktops/lxqt/core/lxqt-common/default.nix
index b8076042a049..a4b8f000dc7b 100644
--- a/pkgs/desktops/lxqt/core/lxqt-common/default.nix
+++ b/pkgs/desktops/lxqt/core/lxqt-common/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
   postPatch = lxqt.standardPatch
   + ''
     substituteInPlace ./startlxqt.in \
+      --replace  "cp " "cp --no-preserve=mode " \
       --replace xmessage "${xmessage}"/bin/xmessage
   '';
 
