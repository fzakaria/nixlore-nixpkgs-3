From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxHeaders: 7.3 -> 7.4
Date: Thu, 31 Dec 2026 21:41:07 +0000
Message-ID: <609967.patch.4f248a58586c@nixpkgs.nixlore.dev>
In-Reply-To: <609967@nixpkgs.nixlore.dev>
References: <609967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609967/commits/4f248a58586ce87bc13408294fa74d524853af59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index b879dd5a93f1..528952fc7f80 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -159,13 +159,13 @@ in
 
   linuxHeaders =
     let
-      version = "7.3";
+      version = "7.4";
     in
     makeLinuxHeaders {
       inherit version;
       src = fetchurl {
         url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
-        hash = "sha256-hzY8JPEOBjIes2J2VSEJTpRHH2v/i84taz5A858ASVM=";
+        hash = "sha256-WeSkSScQEgwru7QwiiMBN9QOXDrd/aZW70QxU/AsXbY=";
       };
       patches = [
         ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
