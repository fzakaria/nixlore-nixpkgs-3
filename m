From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] No mutable SSH keys by default for immutable users
Date: Sun, 24 Jun 2018 13:18:58 +0000
Message-ID: <42526.patch.74f0263b335d@nixpkgs.nixlore.dev>
In-Reply-To: <42526@nixpkgs.nixlore.dev>
References: <42526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42526/commits/74f0263b335d379d3e56f036a066f7ebd566cfec
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are security concerns: someone could upload a new SSH key,
and we will never know. This still can be extended or overridden.

The %h placeholder is added to fit both sshd_config and
pam_ssh_agent_auth.
---
 nixos/modules/services/networking/ssh/sshd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 961e72b2b810..5880339ffc9f 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -405,7 +405,9 @@ in
       };
 
     services.openssh.authorizedKeysFiles =
-      [ ".ssh/authorized_keys" ".ssh/authorized_keys2" "/etc/ssh/authorized_keys.d/%u" ];
+      [ "/etc/ssh/authorized_keys.d/%u" ]
+      ++ lib.optionals config.users.mutableUsers
+      [ "%h/.ssh/authorized_keys" "%h/.ssh/authorized_keys2" ];
 
     services.openssh.extraConfig = mkOrder 0
       ''
