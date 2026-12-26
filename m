From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] t3code: add procps on Linux and support extraPackages
Date: Sat, 26 Dec 2026 02:55:45 +0000
Message-ID: <607480.patch.c822e509a4dd@nixpkgs.nixlore.dev>
In-Reply-To: <607480@nixpkgs.nixlore.dev>
References: <607480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607480/commits/c822e509a4ddf4b84effe5fb862dcab2eea2b239
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 7c4a4143df4b..7f5ab2a54e38 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -6,6 +6,7 @@
   cloudflared,
   symlinkJoin,
   makeBinaryWrapper,
+  procps,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -41,6 +42,7 @@
   opencode,
   enableResourceMonitor ? true,
   enableTelemetry ? false,
+  extraPackages ? [ ],
   t3code-unwrapped ? callPackage ./unwrapped.nix { },
   t3code-resource-monitor ? callPackage ./resource-monitor.nix { inherit t3code-unwrapped; },
 }:
@@ -63,7 +65,9 @@ let
     ++ lib.optionals enableGit [ git ]
     ++ lib.optionals enableGitLab [ glab ]
     ++ lib.optionals enableJujutsu [ jujutsu ]
-    ++ lib.optionals enableOpencode [ opencode ];
+    ++ lib.optionals enableOpencode [ opencode ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ procps ]
+    ++ extraPackages;
 
   wrapperArgs =
     lib.optionals (runtimePackages != [ ]) [
