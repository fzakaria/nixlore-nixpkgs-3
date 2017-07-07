From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] openjdk 9: ea+176 -> ea+180
Date: Fri, 07 Jul 2017 00:29:43 +0000
Message-ID: <27194.patch.c0cbccc93c0c@nixpkgs.nixlore.dev>
In-Reply-To: <27194@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194/commits/c0cbccc93c0c678dcb21337c60fee9e896a45572
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/9.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
index 80f6d97512b9..045a125a75a2 100644
--- a/pkgs/development/compilers/openjdk/9.nix
+++ b/pkgs/development/compilers/openjdk/9.nix
@@ -22,41 +22,41 @@ let
       throw "openjdk requires i686-linux or x86_64 linux";
 
   update = "";
-  build = "176";
+  build = "180";
   baseurl = "http://hg.openjdk.java.net/jdk9/jdk9";
   repover = "jdk-9${update}+${build}";
   paxflags = if stdenv.isi686 then "msp" else "m";
   jdk9 = fetchurl {
              url = "${baseurl}/archive/${repover}.tar.gz";
-             sha256 = "0ap579769gj4sxhzqrd2wf4isdx8qyiknbjsxjn6wn6ckm5gv29k";
+             sha256 = "05f3i6p35nh4lwh17znkmwbb8ccw1hl1qs5hnqivpph27lpdpqnn";
           };
   langtools = fetchurl {
              url = "${baseurl}/langtools/archive/${repover}.tar.gz";
-             sha256 = "00sl656haglp1ihyra60j004xpigsbcrq76v2rz8gv0nv1dvb3ks";
+             sha256 = "0gpgg0mz29jvfck6p6kqqyi3b9lx3d4s3h0dnriswmjnw0dy3bc6";
           };
   hotspot = fetchurl {
              url = "${baseurl}/hotspot/archive/${repover}.tar.gz";
-             sha256 = "13fpmabylg3sfx5hi17swq04j41fna10iphfcsxdj3azsmsgd6z4";
+             sha256 = "1zb0pzfgnykpllm9ibwqqrzhbsxdxq1cj5rdmd5h51qjfzd8k3js";
           };
   corba = fetchurl {
              url = "${baseurl}/corba/archive/${repover}.tar.gz";
-             sha256 = "13rqfw214wrskfbjjg02grvi4hdr27g8idfdg00hvcfgak1s1i6j";
+             sha256 = "1rv4gcidr0b71d7wkchx4g3gxkirpg98y0mlicqaah1vmvx3knkp";
           };
   jdk = fetchurl {
              url = "${baseurl}/jdk/archive/${repover}.tar.gz";
-             sha256 = "172xf7q21r1jblbayaqg2kk074nphycby0hmgbfiyg7lqh2w0dqq";
+             sha256 = "1g3dwszz7v8812fp53vpsbmd5ingzwym8kwz4iq45bf0d1df95x9";
           };
   jaxws = fetchurl {
              url = "${baseurl}/jaxws/archive/${repover}.tar.gz";
-             sha256 = "1i55pzh2g5lp3injj2vrm72ipl6jrf0kjl5c53f98fg86095ap1d";
+             sha256 = "0f7vblr4c322rvjgaim8lp91s9gkf1sf31mgzhl433h5m5hs5z26";
           };
   jaxp = fetchurl {
              url = "${baseurl}/jaxp/archive/${repover}.tar.gz";
-             sha256 = "0031ch90kdxnzpnm9jizwcabgsxylaqmchwj11gc4f89jcp49amw";
+             sha256 = "1c552q4360aqfr8h6720ckk8sn4fw8c5nix5gc826sj4vrk7gqz2";
           };
   nashorn = fetchurl {
              url = "${baseurl}/nashorn/archive/${repover}.tar.gz";
-             sha256 = "15qswf7agjshpz6g00gbapwlrbc2n7mawnwam6sg02cdmbmw5grg";
+             sha256 = "1hi9152w94gkwypj32nlxzp7ryzc04pp72qvr4z9m2vdc85hglhc";
           };
   openjdk9 = stdenv.mkDerivation {
     # name = "openjdk-9u${update}b${build}";
