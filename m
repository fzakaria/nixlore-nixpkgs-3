From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/50] gnuradio.plugins.ais: make it incompatible with gnuradio not 3.7
Date: Sun, 05 Apr 2020 21:49:15 +0000
Message-ID: <84401.patch.e6f02ce1b82a@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/e6f02ce1b82a9d861448446a957f38a0c30cb321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/ais.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/plugins/ais.nix b/pkgs/applications/radio/gnuradio/plugins/ais.nix
index 0cc1ebe5570f..a3313dbfe0c9 100644
--- a/pkgs/applications/radio/gnuradio/plugins/ais.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/ais.nix
@@ -14,6 +14,8 @@
 
 assert pythonSupport -> python != null && swig != null;
 
+assert stdenv.lib.asserts.assertMsg (gnuradio.branch == "3.7") "gnuradio.plugins.ais is not supported by a gnuradio version other then 3.7";
+
 stdenv.mkDerivation {
   pname = "gr-ais";
   version = "2015-12-20";
