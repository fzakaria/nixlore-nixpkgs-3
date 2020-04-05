From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/50] gnuradio.plugins.gsm: make it incompatible with gnuradio not 3.7
Date: Sun, 05 Apr 2020 21:49:20 +0000
Message-ID: <84401.patch.bc252a68843e@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/bc252a68843ea3ad1259a7d199d996e989315388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/gsm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/plugins/gsm.nix b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
index fda336fbc953..9989397a5628 100644
--- a/pkgs/applications/radio/gnuradio/plugins/gsm.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
@@ -15,6 +15,9 @@
 
 assert pythonSupport -> python != null && swig != null;
 
+# See https://github.com/ptrkrysik/gr-gsm/issues/475
+assert stdenv.lib.asserts.assertMsg (gnuradio.branch == "3.7") "gnuradio.plugins.gsm is not supported by a gnuradio version other then 3.7";
+
 stdenv.mkDerivation {
   pname = "gr-gsm";
   version = "2016-08-25";
