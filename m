From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/85] pythonPackages.txrequests: disable tests
Date: Thu, 06 Oct 2016 05:49:33 +0000
Message-ID: <19284.patch.7d0a59d0d2fc@nixpkgs.nixlore.dev>
In-Reply-To: <19284@nixpkgs.nixlore.dev>
References: <19284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19284/commits/7d0a59d0d2fca64622ea8da4b654f480aa2142e7
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7bf1d11452fa6d6c32bd0de98a51c294312277bb)
---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb18e5a8c27b..b3844ccfb8e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26588,6 +26588,8 @@ in modules // {
     };
     propagatedBuildInputs = with self; [ twisted requests2 cryptography ];
 
+    # Require network access
+    doCheck = false;
     checkPhase = ''
       ${python.interpreter} -m unittest discover
     '';
