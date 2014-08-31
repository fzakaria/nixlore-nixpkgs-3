From: "Vladimir Still" <xstill@mail.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sshd: Fix typo in assetion.
Date: Sun, 31 Aug 2014 15:28:04 +0000
Message-ID: <3901.patch.13bbce96c3fe@nixpkgs.nixlore.dev>
In-Reply-To: <3901@nixpkgs.nixlore.dev>
References: <3901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3901/commits/13bbce96c3fefa68cb81f36e171512bf5c84fc31
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 956c31a8ba36..379dec2e92c1 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -420,7 +420,7 @@ in
       })
       ++ flip map cfg.listenAddresses ({ addr, port }: {
         assertion = addr != null;
-        message = "addr must be spefied in each listenAddresses entry";
+        message = "addr must be specified in each listenAddresses entry";
       });
 
   };
