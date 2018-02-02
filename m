From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nixops-dns: more background on user option
Date: Fri, 02 Feb 2018 00:58:38 +0000
Message-ID: <34511.patch.56b6a52c8859@nixpkgs.nixlore.dev>
In-Reply-To: <34511@nixpkgs.nixlore.dev>
References: <34511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34511/commits/56b6a52c885965b618a9696550bf6eb13e1964ca
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nixops-dns.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
index d63f491ea2c0..2bb1263b7fa2 100644
--- a/nixos/modules/services/networking/nixops-dns.nix
+++ b/nixos/modules/services/networking/nixops-dns.nix
@@ -22,6 +22,8 @@ in
         type = types.str;
         description = ''
           The user the nixops-dns daemon should run as.
+          This should be the user, which is also used for nixops and
+          have the .nixops directory in its home.
         '';
       };
 
