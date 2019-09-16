From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] plex-media-player: 2.42.0.1013 -> 2.43.0.1015
Date: Mon, 16 Sep 2019 20:31:04 +0000
Message-ID: <68938.patch.9109bf9ea9bd@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/9109bf9ea9bd9974fad86ec1f758cf1af9ffb0c4
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index c92adc865cc1..dc26a9f8794b 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.42.0.1013";
-  vsnHash = "712b8c6f";
+  version = "2.43.0.1015";
+  vsnHash = "c1291c39";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "0akxmd7hhdlxzkpryl2zygs96av6nnlsrgdlnc3i6210ghmh21p2";
+    sha256 = "0hxznvwjal7wcv3a06m6ysimdb2029ywqpj9kfq534fkyks6fr4s";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index 9835e305f4a5..f9cbc35a7857 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "148-aa5f46f1b12c68";
+  webClientBuildId = "149-466665d1b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.7.1-aa5f46f";
+  webClientTvBuildId = "4.9.0-466665d";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "1g5p9avx51v1j14ddyyclxawx32m0a3k8q25rci5cbbg5a93crls";
+    sha256 = "1ir1z543hsswsfnxchr8kbw7h9gnhbb11n3qyw2njkyxc7g7m2r8";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "1ah955659szn0jd602k2487a0mk4nrabjpkqplmd6qdmgpa6hgj9";
+    sha256 = "02zrldnh875k8f03rsf349gsgabx8h46z3sddn4jrwwkwdpnhyr0";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "0zhpjlnwlgbz01cznvv3gni42qynhbvww2jmr6j2raamgxn1w5xc";
+    sha256 = "18b44rsqqd1ma4rpl2cl6vanw2s6fpnqq6yqxnq3ypxqd5lgzw3c";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "0q26q12vvg00swdw24yyvn09144b90nr8653msqpx91x9sm5aiq4";
+    sha256 = "1mg04kp8w0mpmz2154q2yibl9wfy6gw7g4rvjd1ss9q3q0csy4wr";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0gmhk7jgm37arqnxz92qni4qrsbf0sgqgmgsvfs2gkyn1wxj3xqr";
+    sha256 = "1infhlcrij42rzpabrcz4gpvnkcylxvivj2i9f9ial1l9nyxhgny";
   };
 }
