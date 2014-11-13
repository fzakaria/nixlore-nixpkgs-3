From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ssh-agent: use types.nullOr
Date: Thu, 13 Nov 2014 20:46:52 +0000
Message-ID: <4981.patch.2fd7e5f39d8f@nixpkgs.nixlore.dev>
In-Reply-To: <4981@nixpkgs.nixlore.dev>
References: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981/commits/2fd7e5f39d8fd18646bba2fa7fbf69baf21a86ff
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 6b7295722485..c9bfe2fe0f70 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -60,7 +60,7 @@ in
       };
 
       agentTimeout = mkOption {
-        type = types.string;
+        type = types.nullOr types.string;
         default = "1h";
         description = ''
           How long to keep the private keys in memory. Use null to keep them forever.
