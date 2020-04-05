From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/50] gnuradio.plugins.nacl: make it incompatible with gnuradio not 3.7
Date: Sun, 05 Apr 2020 21:49:23 +0000
Message-ID: <84401.patch.2e4d6ec6272d@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/2e4d6ec6272da2cb084f1ba270d309a01151f6eb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/nacl.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/plugins/nacl.nix b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
index fb9f7123fdbf..28a3ca958e4c 100644
--- a/pkgs/applications/radio/gnuradio/plugins/nacl.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
@@ -15,6 +15,8 @@
 
 assert pythonSupport -> python != null && swig != null;
 
+assert stdenv.lib.asserts.assertMsg (gnuradio.branch == "3.7") "gnuradio.plugins.nacl is not supported by a gnuradio version other then 3.7";
+
 stdenv.mkDerivation {
   pname = "gr-nacl";
   version = "2017-04-10";
