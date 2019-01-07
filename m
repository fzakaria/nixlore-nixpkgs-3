From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpupower: add bash_completion_dir
Date: Mon, 07 Jan 2019 13:17:38 +0000
Message-ID: <53562.patch.c062bd55fd18@nixpkgs.nixlore.dev>
In-Reply-To: <53562@nixpkgs.nixlore.dev>
References: <53562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53562/commits/c062bd55fd18a442340f970b7b5a963815a3d566
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added in linux_testing 5.0-rc1
---
 pkgs/os-specific/linux/cpupower/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index 2b8efe7e7449..0f9ae651e131 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation {
     "localedir=$(out)/share/locale"
     "docdir=$(out)/share/doc/cpupower"
     "confdir=$(out)/etc"
+    "bash_completion_dir=$(out)/share/bash-completion/completions"
   ];
 
   enableParallelBuilding = true;
