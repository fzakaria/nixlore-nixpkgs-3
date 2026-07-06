From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.trezor-agent: remove keyrings-alt
Date: Mon, 06 Jul 2026 07:37:04 +0000
Message-ID: <538899.patch.82cd71e3bae0@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/82cd71e3bae0cda56470bd69ed269269c8ffe164
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073704.E8IhVEFLNHEN_IkAH5ynfBwylw2Is6cylqazQcjx46I@z>

Neither trezor-agent nor libagent uses keyring; in trezorlib only the
trezorctl command line does.

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01NeFHfhm6NVcGqr4U6Yw6iv
---
 pkgs/development/python-modules/trezor-agent/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/trezor-agent/default.nix b/pkgs/development/python-modules/trezor-agent/default.nix
index 2afeac644302..4b92465828aa 100644
--- a/pkgs/development/python-modules/trezor-agent/default.nix
+++ b/pkgs/development/python-modules/trezor-agent/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   trezor,
   libagent,
-  keyrings-alt,
   nix-update-script,
 }:
 
@@ -28,7 +27,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     libagent
     trezor
-    keyrings-alt
   ];
 
   doCheck = false;
