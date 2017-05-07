From: "John Ramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Switched from phases to buildCommand, and moved makeWrapper to nativeBuildInputs as reccomended.
Date: Sun, 07 May 2017 23:10:01 +0000
Message-ID: <25600.patch.69ecd62a955d@nixpkgs.nixlore.dev>
In-Reply-To: <25600@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600/commits/69ecd62a955d8ddd640b2ebb94d451ce3318be7a
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/nylas-mail/default.nix        | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
index 47f633c7cfcc..9073899fd6c3 100644
--- a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
     else
       throw "NylasMail is not supported on ${stdenv.system}";
 
-  # Build dependencies
   propagatedBuildInputs = [
     alsaLib
     atk
@@ -82,12 +81,12 @@ stdenv.mkDerivation rec {
     xorg.libxkbfile
   ];
 
-  # Runtime dependencies
-  buildInputs = [ makeWrapper gnome2.gnome_keyring ];
 
-  phases = [ "unpackPhase" ];
+  buildInputs = [ gnome2.gnome_keyring ];
 
-  unpackPhase = ''
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
     mkdir -p $out
 
     ${dpkg}/bin/dpkg-deb -x $src unpacked
