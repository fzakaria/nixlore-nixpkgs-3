From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/57] nixos/acme: create a symlink from cert back to account
Date: Sat, 26 Dec 2026 21:42:01 +0000
Message-ID: <607782.patch.51c3961e85d6@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/51c3961e85d65b683f5cc309e048e4af6bab3cf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows discovering which account is used for which cert, which in
turn allows distinguishing used from unused accounts in the upcoming
conflict resolution scenarios around key type changes which result in the
same (email, server) tuple.

(cherry picked from commit adc2eeb2bdf43cfb31f5b86bac848f99d855844b)
---
 nixos/modules/security/acme/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 4a868b325bde..62e6df64f2ee 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -634,6 +634,15 @@ let
 
           touch out/acme-success
 
+          # Bind the last active account for the certificate to add an option
+          # for conflict resolution when removing key type from the account
+          # causes collisions in the (email, server) tuple that generally
+          # stem from account key type changes. That means only one of these
+          # collisions is typically active.
+          ln -sfn \
+            ${lib.escapeShellArg accountDir} \
+            ${lib.escapeShellArg "/var/lib/acme/.lego/${cert}/account"}
+
           # Copy all certs to the "real" certs directory
           # lego has only an interesting subset of files available,
           # construct reasonably compatible files that clients can consume
