From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doitlive: relax flit-core build requirementi
Date: Sat, 26 Dec 2026 04:14:17 +0000
Message-ID: <607507.patch.661544450763@nixpkgs.nixlore.dev>
In-Reply-To: <607507@nixpkgs.nixlore.dev>
References: <607507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607507/commits/6615444507632b1c7c74756ba7d597a99eacb069
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/do/doitlive/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index 92ef3fc9a517..928b45d30265 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -28,6 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = with python3Packages; [
     click
     click-completion
