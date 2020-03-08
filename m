From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Note about BuckleScript's build process and why `BS_TRAVIS_CI=1` is needed
Date: Sun, 08 Mar 2020 17:45:34 +0000
Message-ID: <82068.patch.0f0cb0b85752@nixpkgs.nixlore.dev>
In-Reply-To: <82068@nixpkgs.nixlore.dev>
References: <82068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82068/commits/0f0cb0b8575247d3220cc9e352b12a98ac6447db
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bs-platform/build-bs-platform.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
index ed4e5ebba2f3..d7d0fe0b12be 100644
--- a/pkgs/development/compilers/bs-platform/build-bs-platform.nix
+++ b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
   pname = "bs-platform";
 
   BS_RELEASE_BUILD = "true";
+
+  # BuckleScript's idiosyncratic build process only builds artifacts required
+  # for editor-tooling to work when this environment variable is set:
+  # https://github.com/BuckleScript/bucklescript/blob/7.2.0/scripts/install.js#L225-L227
   BS_TRAVIS_CI = "1";
 
   buildInputs = [ nodejs python3 custom-ninja ];
