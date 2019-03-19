From: "Justin Wood" <justin.k.wood@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Go back to using the _checkouts directory
Date: Tue, 19 Mar 2019 16:22:33 +0000
Message-ID: <57909.patch.3e412d06f614@nixpkgs.nixlore.dev>
In-Reply-To: <57909@nixpkgs.nixlore.dev>
References: <57909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57909/commits/3e412d06f614533389c6a1fbfe5d8d63421855d6
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/rebar3-release.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index 613fb124a18c..617bff90a762 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -48,9 +48,9 @@ let
     configurePhase = ''
       runHook preConfigure
       rm -rf _build
-      mkdir _build
+      mkdir _checkouts
       for dep in ${toString beamDeps}; do
-          ln -s $dep _build/
+          ln -s $dep _checkouts/
       done
       runHook postConfigure
     '';
