From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Don't fail if the default value of an option for the manual cannot be evaluated.
Date: Sat, 07 Feb 2015 16:49:58 +0000
Message-ID: <6218.patch.de5caf759392@nixpkgs.nixlore.dev>
In-Reply-To: <6218@nixpkgs.nixlore.dev>
References: <6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6218/commits/de5caf7593920408ddbbe2f60bffa09dd8ca46c6
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index eed43daaeccf..7283a5a09079 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -99,7 +99,10 @@ rec {
           type = opt.type.name or null;
         }
         // (if opt ? example then { example = scrubOptionValue opt.example; } else {})
-        // (if opt ? default then { default = scrubOptionValue opt.default; } else {})
+        // (if opt ? default then (
+          let canEval = (builtins.tryEval (builtins.deepSeq opt.default null)).success; in
+          { default = if canEval then scrubOptionValue opt.default else
+              "Default value could not be evaluated."; }) else {})
         // (if opt ? defaultText then { default = opt.defaultText; } else {});
 
         subOptions =
