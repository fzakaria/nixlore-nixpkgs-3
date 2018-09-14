From: "Julien Moutinho" <julm+nix@autogeree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmilter: fix bindSocket.path
Date: Fri, 14 Sep 2018 03:53:37 +0000
Message-ID: <46637.patch.f05833840055@nixpkgs.nixlore.dev>
In-Reply-To: <46637@nixpkgs.nixlore.dev>
References: <46637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46637/commits/f058338400555d6557e88972d0445505280c0ee5
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When /run/rmilter/ is wiped out the rmilter.sock is removed,
causing postfix to fail to contact rmilter.
Probably like described here: https://github.com/benoitc/gunicorn/issues/1524#issuecomment-327911208
---
 nixos/modules/services/mail/rmilter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/rmilter.nix b/nixos/modules/services/mail/rmilter.nix
index cda886441096..ddfdcfea28ed 100644
--- a/nixos/modules/services/mail/rmilter.nix
+++ b/nixos/modules/services/mail/rmilter.nix
@@ -89,7 +89,7 @@ in
 
       bindSocket.path = mkOption {
        type = types.str;
-       default = "/run/rmilter/rmilter.sock";
+       default = "/run/rmilter.sock";
        description = ''
           Path to Unix domain socket to listen on.
         '';
