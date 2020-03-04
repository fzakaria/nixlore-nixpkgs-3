From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: force symlink from fullchain.pem to cert.pem
Date: Wed, 04 Mar 2020 10:21:00 +0000
Message-ID: <81709.patch.08795a97f48c@nixpkgs.nixlore.dev>
In-Reply-To: <81709@nixpkgs.nixlore.dev>
References: <81709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81709/commits/08795a97f48c0fae2f9f4ce2d7df73d13d517237
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c32da2ed9c48cfb9817e7acd9d4534b4945cabdb)

Co-authored-by: emily <vcs@emily.moe>
---
 nixos/modules/security/acme.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 5c3f5bf93308..9e37d11161b8 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -327,7 +327,7 @@ in
                             cp -p ${spath}/certificates/${keyName}.key key.pem
                             cp -p ${spath}/certificates/${keyName}.crt fullchain.pem
                             cp -p ${spath}/certificates/${keyName}.issuer.crt chain.pem
-                            ln -s fullchain.pem cert.pem
+                            ln -sf fullchain.pem cert.pem
                             cat key.pem fullchain.pem > full.pem
                             chmod ${rights} *.pem
                             chown '${data.user}:${data.group}' *.pem
