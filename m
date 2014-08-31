From: "Vladimir Still" <xstill@mail.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sshd: Add note about listening on port 22 to listenAddresses.
Date: Sun, 31 Aug 2014 15:28:03 +0000
Message-ID: <3901.patch.a2394f09c700@nixpkgs.nixlore.dev>
In-Reply-To: <3901@nixpkgs.nixlore.dev>
References: <3901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3901/commits/a2394f09c7003efc238eb065afdd57221f6ba257
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 9b2f56fa400a..956c31a8ba36 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -151,7 +151,8 @@ in
         description = ''
           List of addresses and ports to listen on (ListenAddress directive
           in config). If port is not specified for address sshd will listen
-          on all ports specified by ports option.
+          on all ports specified by <literal>ports</literal> option.
+          NOTE: this will override default listening on all local addresses and port 22.
           NOTE: setting this option won't automatically enable given ports
           in firewall configuration.
         '';
