From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.triton.gpuCheck: run pytest only once
Date: Mon, 28 Dec 2026 16:31:08 +0000
Message-ID: <608562.patch.a143cbfeceb6@nixpkgs.nixlore.dev>
In-Reply-To: <608562@nixpkgs.nixlore.dev>
References: <608562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608562/commits/a143cbfeceb6ac44c1c992148712925a314415f9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/python-modules/triton/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 74a996c14718..82366eff831d 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -376,6 +376,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         "python/test/unit"
       ];
 
+      dontUsePytestCheck = true;
       checkPhase = "pytestCheckPhase";
 
       installPhase = "touch $out";
