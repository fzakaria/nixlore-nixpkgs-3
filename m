From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] Add comment about limitation on __internal.check
Date: Fri, 13 Mar 2015 23:21:33 +0000
Message-ID: <6794.patch.772b8869d28e@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794/commits/772b8869d28e9901370277ff3ba82c1d912482ef
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 26193b269410..9ed2917df50a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -61,6 +61,10 @@ rec {
       # Traverse options and extract the option values into the final
       # config set.  At the same time, check whether all option
       # definitions have matching declarations.
+      # !!! __internal.check's value can't depend on any other config values
+      # without an infinite recursion. One way around this is to make the
+      # 'config' passed around to the modules be unconditionally unchecked,
+      # and only do the check in 'result'.
       config = yieldConfig prefix options;
       yieldConfig = prefix: set:
         let res = removeAttrs (mapAttrs (n: v:
