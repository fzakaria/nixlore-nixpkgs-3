From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-slack: use goolm, drop libolm support
Date: Wed, 16 Dec 2026 18:23:37 +0000
Message-ID: <603324.patch.5b4f0bbd3d51@nixpkgs.nixlore.dev>
In-Reply-To: <603324@nixpkgs.nixlore.dev>
References: <603324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603324/commits/5b4f0bbd3d5162f6ef250bb65ba2d6259b53d12a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md      |  2 ++
 pkgs/by-name/ma/mautrix-slack/package.nix | 10 ----------
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..c3ac56b08575 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -59,6 +59,8 @@
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
 
+- `mautrix-slack` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
+
 - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
   See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
 
diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 588309f54178..ceceaa56f900 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -2,17 +2,10 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  olm,
   nix-update-script,
   versionCheckHook,
   testers,
   mautrix-slack,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
 }:
 buildGoModule (finalAttrs: {
   pname = "mautrix-slack";
@@ -28,9 +21,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-0zCakzqQUvgGI4WjEz3PcgTJlhbSiQZC/+j3liwRa+s=";
 
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional (!withGoolm) "libolm";
-
   # These tests call slackBlocksToMatrix with a context that has no user login,
   # but GetMentionedMessageURL unconditionally type-asserts it from the context.
   # Upstream's CI never runs `go test`, so the test remains broken.
