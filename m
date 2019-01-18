From: "Vladimir Mosienko" <vm.drwowa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix segfault with newest Qt
Date: Fri, 18 Jan 2019 06:45:06 +0000
Message-ID: <54259.patch.2c4172250d9d@nixpkgs.nixlore.dev>
In-Reply-To: <54259@nixpkgs.nixlore.dev>
References: <54259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54259/commits/2c4172250d9def824535b5914fb799508d6499e5
X-GitHub-Login: DrWowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c18c3158665..b3bf7ec9bed3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5718,7 +5718,7 @@ in
 
   ted = callPackage ../tools/typesetting/ted { };
 
-  teamviewer = libsForQt5.callPackage ../applications/networking/remote/teamviewer { };
+  teamviewer = libsForQt56.callPackage ../applications/networking/remote/teamviewer { };
 
   teleconsole = callPackage ../tools/misc/teleconsole { };
 
