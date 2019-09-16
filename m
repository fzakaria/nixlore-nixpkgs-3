From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] plex-media-player: 2.41.0.1010 -> 2.42.0.1013
Date: Mon, 16 Sep 2019 20:31:03 +0000
Message-ID: <68938.patch.f7c654d65640@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938/commits/f7c654d656406d61023dd548324a45fe2adc1fb5
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix            |  6 +++---
 pkgs/applications/video/plex-media-player/deps.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index c0edabe0a608..c92adc865cc1 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,14 +11,14 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.41.0.1010";
-  vsnHash = "286e05db";
+  version = "2.42.0.1013";
+  vsnHash = "712b8c6f";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "1wsybq2zgxqd981vkcw8dk8rbri11ynni5bs1q43k19slx061rm5";
+    sha256 = "0akxmd7hhdlxzkpryl2zygs96av6nnlsrgdlnc3i6210ghmh21p2";
   };
 
   nativeBuildInputs = [ pkgconfig cmake python3 ];
diff --git a/pkgs/applications/video/plex-media-player/deps.nix b/pkgs/applications/video/plex-media-player/deps.nix
index a3328f0a1d50..9835e305f4a5 100644
--- a/pkgs/applications/video/plex-media-player/deps.nix
+++ b/pkgs/applications/video/plex-media-player/deps.nix
@@ -1,28 +1,28 @@
 { fetchurl }:
 
 rec {
-  webClientBuildId = "144-56c0a921b12c68";
+  webClientBuildId = "148-aa5f46f1b12c68";
   webClientDesktopBuildId = "3.104.2-1b12c68";
-  webClientTvBuildId = "4.5.1-56c0a92";
+  webClientTvBuildId = "4.7.1-aa5f46f";
 
   webClient = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/buildid.cmake";
-    sha256 = "0ivw949f6b22i7rn9nqvw0iz3cmppc9g88qlx57dhghslsgr7llc";
+    sha256 = "1g5p9avx51v1j14ddyyclxawx32m0a3k8q25rci5cbbg5a93crls";
   };
   webClientDesktopHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz.sha1";
-    sha256 = "04d2r6awlfzgvxxdz3qj9xd5dfnlmljasj5r6bjjv3ary41f1764";
+    sha256 = "1ah955659szn0jd602k2487a0mk4nrabjpkqplmd6qdmgpa6hgj9";
   };
   webClientDesktop = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-desktop-${webClientDesktopBuildId}.tar.xz";
-    sha256 = "1mg2w7y9idhzfafz47ic0zyqzhjlr4x3kakfx4vajlsbp5894hb3";
+    sha256 = "0zhpjlnwlgbz01cznvv3gni42qynhbvww2jmr6j2raamgxn1w5xc";
   };
   webClientTvHash = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz.sha1";
-    sha256 = "0mxsj8shll0d3y0wf2zvxvn69axcqjbr5zrj8rpvdvi1mnpscxrj";
+    sha256 = "0q26q12vvg00swdw24yyvn09144b90nr8653msqpx91x9sm5aiq4";
   };
   webClientTv = fetchurl {
     url = "https://artifacts.plex.tv/web-client-pmp/${webClientBuildId}/web-client-tv-${webClientTvBuildId}.tar.xz";
-    sha256 = "0d3szjjxlxzqmn3bxirnmzlhspckg7cl96fpwnrqhbc3m2fmbqj1";
+    sha256 = "0gmhk7jgm37arqnxz92qni4qrsbf0sgqgmgsvfs2gkyn1wxj3xqr";
   };
 }
