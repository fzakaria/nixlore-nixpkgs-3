From: "Friedrich Altheide" <friedrich.altheide@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchGoModules: Add GOPRIVATE impureEnv support
Date: Wed, 16 Dec 2026 06:59:16 +0000
Message-ID: <603089.patch.956a7ccdb435@nixpkgs.nixlore.dev>
In-Reply-To: <603089@nixpkgs.nixlore.dev>
References: <603089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603089/commits/956a7ccdb435d5b5fdce2255d8f6ad3198c73e9a
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contributed by: secunet Security Networks AG
On-behalf-of: @secunet-ag <https://github.com/secunet-ag>

Note: The “Co-authored by” information listed below is provided solely for the purpose of identifying the co-authors and has no bearing on copyright or intellectual property rights.
Co-authored-by: Friedrich Altheide <friedrich.altheide@w34you.de>
---
 pkgs/build-support/go/fetchGoModules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
index 6a7884fc48d1..b4cf5a291d00 100644
--- a/pkgs/build-support/go/fetchGoModules.nix
+++ b/pkgs/build-support/go/fetchGoModules.nix
@@ -69,6 +69,7 @@ lib.extendMkDerivation {
         "GIT_PROXY_COMMAND"
         "SOCKS_SERVER"
         "GOPROXY"
+        "GOPRIVATE"
       ];
 
       configurePhase =
