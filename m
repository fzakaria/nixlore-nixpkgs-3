From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Reference a local copy of the release notes in the 'version too old' warning, plus a redirect to the support links
Date: Thu, 30 Aug 2018 12:11:20 +0000
Message-ID: <45779.patch.a6a0005fed85@nixpkgs.nixlore.dev>
In-Reply-To: <45779@nixpkgs.nixlore.dev>
References: <45779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45779/commits/a6a0005fed854c711d7efafdd4ddc9e681a44cec
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/default.nix b/default.nix
index 2070f648b9a9..f4b2640ac5a0 100644
--- a/default.nix
+++ b/default.nix
@@ -17,7 +17,10 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
           curl https://nixos.org/nix/install | sh
 
     For more information, please see the NixOS release notes at
-    https://nixos.org/nixos/manual.
+    https://nixos.org/nixos/manual or locally at
+    ${toString ./doc/manual/release-notes}.
+
+    If you need further help, see https://nixos.org/nixos/support.html
   ''
 
 else
