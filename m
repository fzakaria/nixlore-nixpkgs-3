From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl: apply CVE-2019-1551 patch
Date: Thu, 19 Mar 2020 09:16:02 +0000
Message-ID: <82928.patch.4e7cded0ac31@nixpkgs.nixlore.dev>
In-Reply-To: <82928@nixpkgs.nixlore.dev>
References: <82928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82928/commits/4e7cded0ac31632e557687c334962206b868aa79
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not upgrading to 1.1.1e because this version introduces
breaking changes, in particular changes the error on EOF.
---
 pkgs/development/libraries/openssl/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index e4adde714216..cb3b92f29582 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -151,6 +151,17 @@ in {
       (if stdenv.hostPlatform.isDarwin
        then ./1.1/use-etc-ssl-certs-darwin.patch
        else ./1.1/use-etc-ssl-certs.patch)
+
+      # not able to use fetchpatch here: infinite recursion
+      # CVE-2019-1551 patches
+      (fetchurl {
+        url = "https://github.com/openssl/openssl/commit/75d8b191a0940db110e84844fea0b023fbf07ca4.patch";
+        sha256 = "0rqwiyhb6avgyg97rbms8n6pd3v3y4zzla3v7kkwly8iixcjpx35";
+      })
+      (fetchurl {
+        url = "https://github.com/openssl/openssl/commit/69f98d55165526f2e5547f3b22ecedca21ea88a7.patch";
+        sha256 = "0xi6zlgc46k8yl43h0zsdaz5j4kk9h0ypyrgiaaks31jhj4cqf8g";
+      })
     ];
     withDocs = true;
   };
