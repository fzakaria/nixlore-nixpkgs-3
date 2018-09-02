From: "Christopher Birkbeck" <cjpbirkbeck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added an example for environment.variable.
Date: Sun, 02 Sep 2018 18:56:53 +0000
Message-ID: <45956.patch.b7b9acbafcab@nixpkgs.nixlore.dev>
In-Reply-To: <45956@nixpkgs.nixlore.dev>
References: <45956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45956/commits/b7b9acbafcab22d9a1c105c128c02b3fc1a0bb64
X-GitHub-Login: cjpbirkbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index b2bfc785f2a3..31adc9b82620 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -34,6 +34,7 @@ in
 
     environment.variables = mkOption {
       default = {};
+      example = { EDITOR = "nvim"; VISUAL = "nvim"; };
       description = ''
         A set of environment variables used in the global environment.
         These variables will be set on shell initialisation (e.g. in /etc/profile).
