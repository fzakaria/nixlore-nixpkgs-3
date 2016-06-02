From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] goPackages.sync: init at 812602587b72df6a2a4f6e30536adc75394a374b
Date: Thu, 02 Jun 2016 00:12:00 +0000
Message-ID: <15914.patch.10e544c8f920@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/10e544c8f9201b4aa22bf75b64b7667f083937b7
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 0e99563a9c2f..03293c6650dc 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2336,6 +2336,14 @@ let
     ];
   };
 
+  sync = buildFromGitHub rec {
+    rev    = "812602587b72df6a2a4f6e30536adc75394a374b";
+    owner  = "anacrolix";
+    repo   = "sync";
+    sha256 = "0pc38wanzws3vzqj0l5pakg3gn2hacqrb4n7pd0sqz083rss5k0l";
+    propagatedBuildInputs = [ missinggo-nofilesystem ];
+  };
+
   envpprof = buildFromGitHub rec {
     rev    = "0383bfe017e02efb418ffd595fc54777a35e48b0";
     owner  = "anacrolix";
