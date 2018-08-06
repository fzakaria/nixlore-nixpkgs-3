From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] always compile libc withLinuxHeader
Date: Mon, 06 Aug 2018 07:08:06 +0000
Message-ID: <44538.patch.3019726851de@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538/commits/3019726851de2881a6e424ca338caff115328c53
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 8b4a213aae05..64d15d5191c8 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -27,7 +27,7 @@
 }:
 
 { name
-, withLinuxHeaders ? false
+, withLinuxHeaders ? true
 , profilingLibraries ? false
 , installLocales ? false
 , withGd ? false
