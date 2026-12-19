From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] ocamlPackages.mldoc: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:34 +0000
Message-ID: <604836.patch.40c9804153f4@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/40c9804153f4b841745f79f895b1e9958da64826
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225234.fgyqjIADnmKgJYhJOeUgYcDG1pyNvQAODWiJCU4HKbg@z>

---
 pkgs/development/ocaml-modules/mldoc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/mldoc/default.nix b/pkgs/development/ocaml-modules/mldoc/default.nix
index 1b77564ce600..3fa6e589f4dd 100644
--- a/pkgs/development/ocaml-modules/mldoc/default.nix
+++ b/pkgs/development/ocaml-modules/mldoc/default.nix
@@ -61,6 +61,8 @@ buildDunePackage (finalAttrs: {
     xmlm
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/logseq/mldoc";
     description = "Another Emacs Org-mode and Markdown parser";
