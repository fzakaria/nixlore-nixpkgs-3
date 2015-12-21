From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python mahotas: does not work on i686
Date: Mon, 21 Dec 2015 08:22:25 +0000
Message-ID: <11857.patch.81b0f551c70d@nixpkgs.nixlore.dev>
In-Reply-To: <11857@nixpkgs.nixlore.dev>
References: <11857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11857/commits/81b0f551c70d6e73bae608ec0873542d748ddc2f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5586d6941f6..a8842516f3a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3288,6 +3288,8 @@ in modules // {
       imread
     ];
 
+    disabled = stdenv.isi686; # Failing tests
+
     meta = with stdenv.lib; {
       description = "Computer vision package based on numpy";
       homepage = https://readthedocs.org/projects/mahotas/;
