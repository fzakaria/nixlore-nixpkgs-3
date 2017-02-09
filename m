From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: Hack around Nix's --arg logic not handling unnamed params
Date: Thu, 09 Feb 2017 16:23:29 +0000
Message-ID: <22592.patch.d680f541bf7a@nixpkgs.nixlore.dev>
In-Reply-To: <22592@nixpkgs.nixlore.dev>
References: <22592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22592/commits/d680f541bf7a1e369cd9faade3ed5618b5917087
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/impure.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 98094e931600..61ef729fa104 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -18,6 +18,11 @@ in
   # so we do it now.
   localSystem ? builtins.intersectAttrs { system = null; platform = null; } args
 
+, # These are needed only because nix's `--arg` command-line logic doesn't work
+  # with unnamed parameters allowed by ...
+  system ? localSystem.system
+, platform ? localSystem.platform
+
 , # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.config/nixpkgs/config.nix.
   config ? let
