From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] arrow-cpp: enable strictDeps
Date: Sun, 27 Dec 2026 11:56:34 +0000
Message-ID: <608021.patch.0cadab10e239@nixpkgs.nixlore.dev>
In-Reply-To: <608021@nixpkgs.nixlore.dev>
References: <608021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608021/commits/0cadab10e2398b711661d83fab824e48bd7a2f1d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227115634.aClgAGlLNF9oGsE-zxovhU7l91lreuNTbw40LdnqHhA@z>

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 076f34e74b76..c8307d497aaf 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -229,6 +229,8 @@ stdenv.mkDerivation (finalAttrs: {
     azure-sdk-for-cpp.storage-files-datalake
   ];
 
+  strictDeps = true;
+
   # fails tests on glibc with this enabled
   hardeningDisable = [ "glibcxxassertions" ];
 
