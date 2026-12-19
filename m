From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] ocamlPackages.magic-trace: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:29 +0000
Message-ID: <604836.patch.6c22d9894000@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/6c22d9894000c4e09ab92eaf5605d769264f83a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225229.pm6tolsTxUhSscUUt1EDJiuIL_z8aE2hGpDZ-M-Ul04@z>

---
 pkgs/development/ocaml-modules/magic-trace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/magic-trace/default.nix b/pkgs/development/ocaml-modules/magic-trace/default.nix
index 46d761367c45..d29c80a3e7fc 100644
--- a/pkgs/development/ocaml-modules/magic-trace/default.nix
+++ b/pkgs/development/ocaml-modules/magic-trace/default.nix
@@ -51,6 +51,8 @@ buildDunePackage (finalAttrs: {
     zstandard
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Collects and displays high-resolution traces of what a process is doing";
     license = lib.licenses.mit;
