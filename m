From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tauon: disable python metadata check
Date: Thu, 10 Dec 2026 17:48:14 +0000
Message-ID: <600440.patch.7f225597180f@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440/commits/7f225597180f2582b15255d96e4d58d1f223ada2
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index bb1cb4b8dd25..cd49a0c7fc1a 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -83,6 +83,9 @@ python3Packages.buildPythonApplication {
   # tauon is a C++ binary embedding Python, so wrapPythonPrograms ignores it.
   dontWrapPythonPrograms = true;
 
+  # python project is called tauon-music-box
+  dontCheckPythonMetadata = true;
+
   nativeBuildInputs = [
     cmake
     gettext
