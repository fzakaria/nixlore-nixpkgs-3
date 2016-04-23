From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] pythonPackages.ipython: fix build
Date: Sat, 23 Apr 2016 14:51:31 +0000
Message-ID: <14927.patch.2effdd56d0fd@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/2effdd56d0fdc65ff0e7b5c45c054bc4d0d0caf5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7475e5095bac..c32bad7a007d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10582,7 +10582,7 @@ in modules // {
     buildInputs = with self; [ nose pkgs.glibcLocales pygments ] ++ optionals isPy27 [mock];
 
     propagatedBuildInputs = with self;
-      [decorator pickleshare simplegeneric traitlets readline requests2 pexpect sqlite3]
+      [decorator pickleshare simplegeneric traitlets readline requests2 pexpect sqlite3 backports_shutil_get_terminal_size]
       ++ optionals stdenv.isDarwin [appnope gnureadline];
 
     LC_ALL="en_US.UTF-8";
