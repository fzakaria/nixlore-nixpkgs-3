From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ics-query: fix build
Date: Sun, 27 Dec 2026 04:03:24 +0000
Message-ID: <607896.patch.3651488fb85a@nixpkgs.nixlore.dev>
In-Reply-To: <607896@nixpkgs.nixlore.dev>
References: <607896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607896/commits/3651488fb85a56d8736ff5e08cec67b77c5e2b54
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ic/ics-query/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/ics-query/package.nix b/pkgs/by-name/ic/ics-query/package.nix
index d47acdc631df..8e0bd290d967 100644
--- a/pkgs/by-name/ic/ics-query/package.nix
+++ b/pkgs/by-name/ic/ics-query/package.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "icalendar"
     "click"
+    "python-dateutil"
     "recurring-ical-events"
     "tzdata"
     "tzlocal"
