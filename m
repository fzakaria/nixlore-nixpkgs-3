From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnutls: remove nettle propagation
Date: Tue, 29 Dec 2026 17:07:01 +0000
Message-ID: <609016.patch.49466b1ca22b@nixpkgs.nixlore.dev>
In-Reply-To: <609016@nixpkgs.nixlore.dev>
References: <609016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609016/commits/49466b1ca22b6ae43176069168c19440650aaaaa
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229170701.DDojmd_bueNjFYLwePBvUkSH9iPVZDl5XNKHFvSTeLs@z>

---
 pkgs/by-name/gn/gnutls/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 252bd86b9080..5c75d569f5b9 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -162,6 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     libunistring
     gettext
     libiconv
+    nettle
   ]
   ++ lib.optional withP11-kit p11-kit
   ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers
@@ -179,8 +180,6 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
-  propagatedBuildInputs = [ nettle ];
-
   # We use static linking, as it leads to smaller runtime closure in a simple way.
   # GnuTLS only pulls a small part of leancrypto functionality and only temporarily:
   # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
