From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshd: Add issue references to services.openssh.authorizedKeysFiles
Date: Sat, 09 Jun 2018 09:21:39 +0000
Message-ID: <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
In-Reply-To: <41745@nixpkgs.nixlore.dev>
References: <41745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41745/commits/1846a85b77c60c2f72c95ee63f7f43a5557f8a48
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 9a6ac024bd43..77673b5287bc 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -413,6 +413,9 @@ in
         unixAuth = cfg.passwordAuthentication;
       };
 
+    # These values are merged with the ones defined externally, see:
+    # https://github.com/NixOS/nixpkgs/pull/10155
+    # https://github.com/NixOS/nixpkgs/pull/41745
     services.openssh.authorizedKeysFiles =
       [ ".ssh/authorized_keys" ".ssh/authorized_keys2" "/etc/ssh/authorized_keys.d/%u" ];
 
