From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] nori: enable structured attributes
Date: Mon, 09 Nov 2026 19:17:06 +0000
Message-ID: <585652.patch.29339a31c3a9@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/29339a31c3a980576951b473b97fd6ae5ffa5b88
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191706.zRPLKfzrY0ozLz-uk4Mzj60k0uzfePoLis7GrGZkSMc@z>

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 pkgs/by-name/no/nori-cli/package.nix | 1 +
 pkgs/by-name/no/nori/package.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index 7f3f4fef3928..e071e56ed74c 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -22,6 +22,7 @@ let
   common = import ./common.nix { inherit lib fetchFromGitHub; };
 in
 rustPlatform.buildRustPackage {
+  __structuredAttrs = true;
   pname = "nori-cli";
   inherit (common) version src cargoLock;
 
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
index bba090b5e485..c8e984c44203 100644
--- a/pkgs/by-name/no/nori/package.nix
+++ b/pkgs/by-name/no/nori/package.nix
@@ -65,6 +65,7 @@ let
   ];
 in
 rustPlatform.buildRustPackage {
+  __structuredAttrs = true;
   pname = "nori";
   inherit (common) version src cargoLock;
 
