From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unnecessary $GIT_SSL_CAINFO from sys env
Date: Tue, 25 Nov 2014 23:33:40 +0000
Message-ID: <5130.patch.72b81cf8bbaa@nixpkgs.nixlore.dev>
In-Reply-To: <5130@nixpkgs.nixlore.dev>
References: <5130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5130/commits/72b81cf8bbaa389c05baf2943b6330f9f333d6b4
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ca.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 8e653cd42847..e17ad448f401 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -16,7 +16,6 @@ with lib;
       { SSL_CERT_FILE          = "/etc/ssl/certs/ca-bundle.crt";
         # FIXME: unneeded - remove eventually.
         OPENSSL_X509_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
-        GIT_SSL_CAINFO         = "/etc/ssl/certs/ca-bundle.crt";
       };
 
   };
