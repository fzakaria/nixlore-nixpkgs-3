From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add description to group.members option
Date: Tue, 15 Oct 2013 14:17:11 +0000
Message-ID: <1076.patch.685900e2a696@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076/commits/685900e2a696b34dcf3aa0bf9ee82506cb3a260e
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index e38593d56023..20ec1bda2810 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -163,6 +163,8 @@ let
         type = with types; listOf string;
         default = [];
         description = ''
+          The user names of the group members, added to the
+          <literal>/etc/group</literal> file.
         '';
       };
 
