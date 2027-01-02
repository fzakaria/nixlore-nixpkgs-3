From: "berker-z" <berker.zor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] marcel-rs: fix nixpkgs ci checks
Date: Sat, 02 Jan 2027 17:01:00 +0000
Message-ID: <610679.patch.152baac08e87@nixpkgs.nixlore.dev>
In-Reply-To: <610679@nixpkgs.nixlore.dev>
References: <610679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610679/commits/152baac08e87bdd9f412cf6d8f5ec2f24107b728
X-GitHub-Login: berker-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/doc/manual/redirects.json       | 3 +++
 pkgs/by-name/ma/marcel-rs/package.nix | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 573983b3ab30..ef5332113170 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,7 @@
 {
+  "module-programs-marcel": [
+    "index.html#module-programs-marcel"
+  ],
   "module-services-cleanuparr": [
     "index.html#module-services-cleanuparr"
   ],
diff --git a/pkgs/by-name/ma/marcel-rs/package.nix b/pkgs/by-name/ma/marcel-rs/package.nix
index d42f5adf98be..a8731e194cc1 100644
--- a/pkgs/by-name/ma/marcel-rs/package.nix
+++ b/pkgs/by-name/ma/marcel-rs/package.nix
@@ -46,6 +46,8 @@ let
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "marcel-rs";
   version = "0-unstable-2027-01-02";
 
