From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netcdfcxx4: fix linking on Darwin
Date: Fri, 27 Sep 2019 20:02:23 +0000
Message-ID: <69692.patch.dfe5071b8233@nixpkgs.nixlore.dev>
In-Reply-To: <69692@nixpkgs.nixlore.dev>
References: <69692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69692/commits/dfe5071b8233700daf163ade1792f8e62b45902b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf-cxx4/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/netcdf-cxx4/default.nix b/pkgs/development/libraries/netcdf-cxx4/default.nix
index d0a69b202feb..4c9d294b784e 100644
--- a/pkgs/development/libraries/netcdf-cxx4/default.nix
+++ b/pkgs/development/libraries/netcdf-cxx4/default.nix
@@ -8,6 +8,10 @@ stdenv.mkDerivation rec {
     sha256 = "05kydd5z9iil5iv4fp7l11cicda5n5lsg5sdmsmc55xpspnsg7hr";
   };
 
+  configureFlags = stdenv.lib.optionals stdenv.isDarwin [
+    "--without-nc-config"
+  ]; # prevent linking failure on Darwin
+
   buildInputs = [ netcdf hdf5 curl ];
   doCheck = true;
 
