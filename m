From: "Robert Klotzner" <robert.klotzner@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add some hint on howto get valid signing keys.
Date: Mon, 18 Feb 2019 18:36:01 +0000
Message-ID: <56004.patch.9f3fe63b5f49@nixpkgs.nixlore.dev>
In-Reply-To: <56004@nixpkgs.nixlore.dev>
References: <56004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56004/commits/9f3fe63b5f491db8a2b9daf20d4cdd4f13623542
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nix-serve.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
index 880a1d361dfe..914ea98eef57 100644
--- a/nixos/modules/services/networking/nix-serve.nix
+++ b/nixos/modules/services/networking/nix-serve.nix
@@ -31,6 +31,15 @@ in
         default = null;
         description = ''
           The path to the file used for signing derivation data.
+          Generate with:
+
+          ```
+          nix-store --generate-binary-cache-key key-name secret-key-file public-key-file
+          ```
+
+          Make sure user `nix-serve` has read access to the private key file.
+
+          For more details see <citerefentry><refentrytitle>nix-store</refentrytitle><manvolnum>1</manvolnum></citerefentry>.
         '';
       };
 
