From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.TestLWPUserAgent: skip network tests
Date: Tue, 15 Dec 2026 19:10:21 +0000
Message-ID: <602910.patch.0fec4db9f07e@nixpkgs.nixlore.dev>
In-Reply-To: <602910@nixpkgs.nixlore.dev>
References: <602910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602910/commits/0fec4db9f07e343496295ad1d8237088ffe8f72e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 2c3b4bf87dd9e373870a67841eaaef8e9d16c456)
---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 291408ede977..e8000ceaaf63 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -34853,6 +34853,9 @@ with self;
       TestRequiresInternet
       TestWarnings
     ];
+    preCheck = ''
+      export NO_NETWORK_TESTING=1
+    '';
     meta = {
       description = "LWP::UserAgent suitable for simulating and testing network calls";
       homepage = "https://github.com/karenetheridge/Test-LWP-UserAgent";
