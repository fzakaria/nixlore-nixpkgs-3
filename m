From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] abcde: specify perl runtime dependencies for abcde-musicbrainz-tool
Date: Sun, 30 Apr 2017 20:27:46 +0000
Message-ID: <25362.patch.c677f51524ac@nixpkgs.nixlore.dev>
In-Reply-To: <25362@nixpkgs.nixlore.dev>
References: <25362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25362/commits/c677f51524ac65eadf107229957ea96cb5707ca3
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/abcde/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/abcde/default.nix b/pkgs/applications/audio/abcde/default.nix
index a729d5cd4efc..ae67ddab0e7a 100644
--- a/pkgs/applications/audio/abcde/default.nix
+++ b/pkgs/applications/audio/abcde/default.nix
@@ -39,6 +39,8 @@ in
 
     buildInputs = [ makeWrapper ];
 
+    propagatedBuildInputs = [ perl DigestSHA MusicBrainz MusicBrainzDiscID ];
+
     installFlags = [ "sysconfdir=$(out)/etc" ];
 
     postInstall = ''
