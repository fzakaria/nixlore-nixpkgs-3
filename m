From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] travis: also check NixOS options
Date: Sat, 30 Apr 2016 17:17:49 +0000
Message-ID: <15118.patch.5b7a1b97d23c@nixpkgs.nixlore.dev>
In-Reply-To: <15118@nixpkgs.nixlore.dev>
References: <15118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15118/commits/5b7a1b97d23cd27fb9719b47cc25a31844f53e09
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will at least catch simple errors in default values and is fairly
cheap, in terms of resource and time consumption, and adds very little
additional output unless there's a failure.
---
 maintainers/scripts/travis-nox-review-pr.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/scripts/travis-nox-review-pr.sh b/maintainers/scripts/travis-nox-review-pr.sh
index 157ccc08f625..e9ca22117aa4 100755
--- a/maintainers/scripts/travis-nox-review-pr.sh
+++ b/maintainers/scripts/travis-nox-review-pr.sh
@@ -26,6 +26,9 @@ elif [[ $1 == build ]]; then
     echo "=== Checking tarball creation"
     nix-build pkgs/top-level/release.nix -A tarball
 
+    echo "=== Checking NixOS options"
+    nix-build --show-trace nixos/release.nix -A options
+
     if [[ $TRAVIS_PULL_REQUEST == false ]]; then
         echo "=== Not a pull request"
     else
