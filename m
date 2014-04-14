From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix gsasl recipe so that it builds on Darwin
Date: Mon, 14 Apr 2014 19:23:41 +0000
Message-ID: <2260.patch.e52d4a0c717e@nixpkgs.nixlore.dev>
In-Reply-To: <2260@nixpkgs.nixlore.dev>
References: <2260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2260/commits/e52d4a0c717ec07d428812f8706ff196bd32f193
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gsasl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gsasl/default.nix b/pkgs/development/libraries/gsasl/default.nix
index a4a3a01299c0..d63ffd734056 100644
--- a/pkgs/development/libraries/gsasl/default.nix
+++ b/pkgs/development/libraries/gsasl/default.nix
@@ -8,7 +8,9 @@ stdenv.mkDerivation rec {
     sha256 = "1rci64cxvcfr8xcjpqc4inpfq7aw4snnsbf5xz7d30nhvv8n40ii";
   };
 
-  buildInputs = [ gss libidn ];
+  buildInputs = [ libidn ] ++ (if stdenv.isDarwin then [] else [ gss ]);
+
+  configureFlags = if stdenv.isDarwin then "--with-gssapi-impl=mit" else "";
 
   doCheck = true;
 
