From: "David Waern" <david.waern@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Service should not fail when no renewal is necessary
Date: Tue, 10 Apr 2018 15:06:26 +0000
Message-ID: <38689.patch.b0f8d17a5fee@nixpkgs.nixlore.dev>
In-Reply-To: <38689@nixpkgs.nixlore.dev>
References: <38689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38689/commits/b0f8d17a5feedb5490656c366f256f9a1f6e1776
X-GitHub-Login: waern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The acme service script re-uses the exit code of the simp_le program
which is 0 on successful change, 1 if no renewal is necessary, and 2 on
error. This causes the service to end up in failed status when no
renewal is necessary, which is wrong.

With this patch the exit code from the acme script is 0 when simp_le
returns 1 and otherwise the same as returned by simp_le.

The postStop script still uses the unchanged exit code from simp_le to
determine wether to run the postRun hook or not.
---
 nixos/modules/security/acme.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index e9676d9dfb15..1942fc7f37e4 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -225,11 +225,15 @@ in
                     simp_le ${escapeShellArgs cmdline}
                     EXITCODE=$?
                     set -e
-                    echo "$EXITCODE" > /tmp/lastExitCode
-                    exit "$EXITCODE"
+                    echo "$EXITCODE" > /tmp/lastSimpleExitCode
+                    if [ "$EXITCODE" = "1" ]; then
+                      exit 0
+                    else
+                      exit "$EXITCODE"
+                    fi
                   '';
                   postStop = ''
-                    if [ -e /tmp/lastExitCode ] && [ "$(cat /tmp/lastExitCode)" = "0" ]; then
+                    if [ -e /tmp/lastSimpleExitCode ] && [ "$(cat /tmp/lastSimpleExitCode)" = "0" ]; then
                       echo "Executing postRun hook..."
                       ${data.postRun}
                     fi
