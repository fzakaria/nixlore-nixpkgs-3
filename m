From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-forked: enable tests
Date: Mon, 28 Dec 2026 12:38:30 +0000
Message-ID: <608455.patch.c19b90a38fca@nixpkgs.nixlore.dev>
In-Reply-To: <608455@nixpkgs.nixlore.dev>
References: <608455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608455/commits/c19b90a38fcafebc63a74edee2d3677446484116
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228123830.qteIGgfZQQ-133lYt81DJ0sZ2wO7gNgzz6C09afFghk@z>

Assisted-by: Claude Code (Opus 5.5, claude-opus-5-5)
---
 pkgs/development/python-modules/pytest-forked/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
index e48a8de3808b..61047366c2fd 100644
--- a/pkgs/development/python-modules/pytest-forked/default.nix
+++ b/pkgs/development/python-modules/pytest-forked/default.nix
@@ -37,8 +37,6 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [ pytest ];
 
-  doCheck = false; # tests lack compat with recent pytest versions
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
