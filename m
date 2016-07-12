From: =?utf-8?q?Martin_Gammels=C3=A6ter?= <martin@mg.am>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy-lang: Add missing lxml dependency
Date: Tue, 12 Jul 2016 09:26:26 +0000
Message-ID: <16881.patch.6c77af6f6065@nixpkgs.nixlore.dev>
In-Reply-To: <16881@nixpkgs.nixlore.dev>
References: <16881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16881/commits/6c77af6f606543b82762d5e063738bfc96d8b5f3
X-GitHub-Login: martingms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mypy-lang/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/mypy-lang/default.nix b/pkgs/development/tools/mypy-lang/default.nix
index d5a5095a262b..d5baf9949449 100644
--- a/pkgs/development/tools/mypy-lang/default.nix
+++ b/pkgs/development/tools/mypy-lang/default.nix
@@ -12,6 +12,8 @@ python35Packages.buildPythonApplication rec {
     sha256 = "12vwgzbpv0n403dvzas5ckw0f62slqk5j3024y65hi9n95r34rws";
   };
 
+  propagatedBuildInputs = with python35Packages; [ lxml ];
+
   meta = with stdenv.lib; {
     description = "Optional static typing for Python";
     homepage    = "http://www.mypy-lang.org";
