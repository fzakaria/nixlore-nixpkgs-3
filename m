From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] remove useless muting lines; they interfere with debugging
Date: Sat, 21 Nov 2015 19:18:01 +0000
Message-ID: <11192.patch.163acc0efa2a@nixpkgs.nixlore.dev>
In-Reply-To: <11192@nixpkgs.nixlore.dev>
References: <11192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11192/commits/163acc0efa2a378b8f3fe74a6350e1a0e179d5f2
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/pure-darwin/standard-sandbox.sb | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/stdenv/pure-darwin/standard-sandbox.sb b/pkgs/stdenv/pure-darwin/standard-sandbox.sb
index 37a9b736e53e..32a911621527 100644
--- a/pkgs/stdenv/pure-darwin/standard-sandbox.sb
+++ b/pkgs/stdenv/pure-darwin/standard-sandbox.sb
@@ -67,8 +67,3 @@
 (allow mach-lookup
        (global-name "com.apple.system.notification_center")
        (global-name "com.apple.system.opendirectoryd.libinfo"))
-
-; mute annoying failures
-(deny (with no-log) file-read-metadata (literal "/etc") (subpath "/usr/bin"))
-
-(deny process-exec* (literal "/usr/bin/arch") (literal "/usr/bin/hostinfo") (literal "/usr/bin/uname"))
