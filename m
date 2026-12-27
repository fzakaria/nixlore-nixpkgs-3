From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baddns: fix build
Date: Sun, 27 Dec 2026 04:03:47 +0000
Message-ID: <607898.patch.435126c1b3fe@nixpkgs.nixlore.dev>
In-Reply-To: <607898@nixpkgs.nixlore.dev>
References: <607898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607898/commits/435126c1b3fefa6a75d26d0d6fcf75b402156e81
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ba/baddns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/baddns/package.nix b/pkgs/by-name/ba/baddns/package.nix
index acb44304acd8..68477dbbd9cd 100644
--- a/pkgs/by-name/ba/baddns/package.nix
+++ b/pkgs/by-name/ba/baddns/package.nix
@@ -19,6 +19,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [ hatchling ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   dependencies = with python3.pkgs; [
     colorama
     cloudcheck
