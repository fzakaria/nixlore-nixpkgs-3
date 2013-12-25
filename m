From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix license
Date: Wed, 25 Dec 2013 07:37:54 +0000
Message-ID: <1407.patch.2b5a680cb45e@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407/commits/2b5a680cb45ec8b951edcda7d5efb9db546b4fdc
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kippo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/kippo/default.nix b/pkgs/servers/kippo/default.nix
index c4487cac6fda..c0af91c90763 100644
--- a/pkgs/servers/kippo/default.nix
+++ b/pkgs/servers/kippo/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
         Default port is 2222. Recommend using something like this for port redirection to default SSH port:
         networking.firewall.extraCommands = '''
         iptables -t nat -A PREROUTING -i IN_IFACE -p tcp --dport 22 -j REDIRECT --to-port 2222''' '';
-      license = "bsd-3";
+      license = self.stdenv.lib.licenses.bsd3;
       platforms = pkgs.stdenv.lib.platforms.linux;
       maintainers = pkgs.stdenv.lib.maintainers.tomberek;
     };
