From: "Tobias Koller" <338484721+tobias-pocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aio-pika: drop pythonRelaxDeps
Date: Thu, 31 Dec 2026 07:17:03 +0000
Message-ID: <609730.patch.b01420d35db0@nixpkgs.nixlore.dev>
In-Reply-To: <609730@nixpkgs.nixlore.dev>
References: <609730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609730/commits/b01420d35db0d671bea8817cf0f82adab7e4dc88
X-GitHub-Login: tobias-pocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aio-pika 10.x requires aiormq>=7.2.4,<8, and its robust channels use
Channel.on_consumer_cancel_callbacks, which aiormq 9.6.4 lacked.
Relaxing the aiormq constraint hid that mismatch; with aiormq 7.2.8
the runtime dependency check passes without it.
---
 pkgs/development/python-modules/aio-pika/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 6a3e955956cd..63428f4cb40f 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "uv_build>=0.9.26,<0.12" uv_build
   '';
 
-  pythonRelaxDeps = [ "aiormq" ];
-
   build-system = [ uv-build ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
