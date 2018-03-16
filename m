From: "giraffito" <37449399+giraffito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security: fix description of sudo.wheelNeedsPassword
Date: Fri, 16 Mar 2018 21:51:13 +0000
Message-ID: <37198.patch.b9639d7e1f2f@nixpkgs.nixlore.dev>
In-Reply-To: <37198@nixpkgs.nixlore.dev>
References: <37198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37198/commits/b9639d7e1f2fac0b21d47db2d16683ae9f58b70c
X-GitHub-Login: giraffito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the previous description mistakenly described the opposite semantics
---
 nixos/modules/security/sudo.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index e0ec77a29594..24283e1d6165 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -47,8 +47,8 @@ in
       default = true;
       description =
         ''
-          Whether users of the <code>wheel</code> group can execute
-          commands as super user without entering a password.
+          Whether users of the <code>wheel</code> group must
+          provide a password to run commands as super user via <command>sudo</command>.
         '';
       };
 
