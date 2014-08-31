From: "Vladimir Still" <xstill@mail.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sshd: Add note about firewall and listenAddresses.
Date: Sun, 31 Aug 2014 15:28:02 +0000
Message-ID: <3901.patch.ac39d839c3dc@nixpkgs.nixlore.dev>
In-Reply-To: <3901@nixpkgs.nixlore.dev>
References: <3901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3901/commits/ac39d839c3dccb2890b64a3fbe1a28d8aba1007f
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 3eb646f07508..9b2f56fa400a 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -152,6 +152,8 @@ in
           List of addresses and ports to listen on (ListenAddress directive
           in config). If port is not specified for address sshd will listen
           on all ports specified by ports option.
+          NOTE: setting this option won't automatically enable given ports
+          in firewall configuration.
         '';
         options = {
           addr = mkOption {
