From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] pythonPackages.txrequests: disable tests
Date: Tue, 16 Aug 2016 22:19:28 +0000
Message-ID: <17783.patch.7d0a59d0d2fc@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/7d0a59d0d2fca64622ea8da4b654f480aa2142e7
X-GitHub-Login: RamKromberg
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
