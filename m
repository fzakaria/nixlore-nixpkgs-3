From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Code review changes
Date: Thu, 25 Apr 2019 15:16:38 +0000
Message-ID: <60219.patch.1cf3257a230c@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219/commits/1cf3257a230c9d0c5bcef523957783af92cd3b57
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 565eee4bf245..feb54affbf83 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -162,9 +162,9 @@ in
         description = ''
           Attribute set of certificates to get signed and renewed. Creates
           <literal>acme-''${cert}.{service,timer}</literal> systemd units for
-          each certificate defined here. Other services can then add
-          dependencies on the created service file to do something when a
-          certificate renews.
+          each certificate defined here. Other services can add dependencies
+          to those units if they rely on the certificates being present,
+          or trigger restarts of the service if certificates get renewed.
         '';
         example = literalExample ''
           {
