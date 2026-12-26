From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpq: fix cross-compilation
Date: Sat, 26 Dec 2026 22:32:40 +0000
Message-ID: <607801.patch.9da3e1f34e7d@nixpkgs.nixlore.dev>
In-Reply-To: <607801@nixpkgs.nixlore.dev>
References: <607801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607801/commits/9da3e1f34e7d7844836c43e3ca2d3814309d6d92
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have this same flag in generic.nix with a condition on PG 19.
Now that we have bumped libpq to v19 as well, we need the flag there to
keep cross compilation working.
---
 pkgs/servers/sql/postgresql/libpq.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 989e0bc59028..c106ae74d13e 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -123,6 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-icu"
     "--without-perl"
     "--without-readline"
+    # Configure needs a little help to find `nm` when cross-compiling.
+    "NM=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}nm"
   ]
   ++ lib.optionals curlSupport [ "--with-libcurl" ]
   ++ lib.optionals gssSupport [ "--with-gssapi" ]
