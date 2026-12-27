From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-desktop: set strictDeps and __structuredAttrs
Date: Sun, 27 Dec 2026 12:38:50 +0000
Message-ID: <608029.patch.381eb1f57eb9@nixpkgs.nixlore.dev>
In-Reply-To: <608029@nixpkgs.nixlore.dev>
References: <608029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608029/commits/381eb1f57eb91585e6d0b3bdd22158d30de243a8
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
index 7aa6ccc2e4f0..c030d94e2749 100644
--- a/pkgs/by-name/cl/claude-desktop/package.nix
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -29,6 +29,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "claude-desktop";
   version = "20.3155.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://downloads.claude.ai/claude-desktop/apt/stable/pool/main/c/claude-desktop/claude-desktop_20.3155.1_amd64.deb";
     hash = "sha256-tBgsN6OKmKSLSODVePSlr5fsaZT53FkKNIfuDsQnaoI=";
