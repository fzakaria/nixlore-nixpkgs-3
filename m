From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] glibc.passthru.tests.withCheck: Triple per-test timeout
Date: Mon, 21 Dec 2026 06:13:31 +0000
Message-ID: <605356.patch.2427de7fa4ab@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/2427de7fa4aba6fab4bd8653be0c23c31dc972bf
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glibc enforces a per-test timeout of <timeoutfactor> * 20s, with timeoutfactor defaulting to 1. On a 2005 Apple Power Mac G5,
some tests randomly hit that 20s timeout when running tests in parallel (so too much load).

Set timeoutfactor to 3, in order to scale per-test timeout to 1min.
---
 pkgs/development/libraries/glibc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 7fda2f55af6a..5d271da44ece 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -240,6 +240,9 @@ in
               # Static linkage *check* fails on non-minimal-bootstrap platforms, but the only test --disable-static-c++-tests
               # affects works nonetheless, and this check failing also rips away CXX for all the other C++ tests...
               (lib.strings.enableFeature false "static-c++-link-check")
+
+              # Give weaker/overloaded hardware a better chance at passing some tests. Per-test timeout is timeoutfactor (default=1) * 20s.
+              (lib.strings.withFeatureAs true "timeoutfactor" "3")
             ];
 
             installCheckInputs = (attrs.installCheckInputs or [ ]) ++ lib.optionals (libgcc != null) [ libgcc ];
