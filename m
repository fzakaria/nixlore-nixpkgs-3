From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] libpq: fix cross-compilation
Date: Mon, 28 Dec 2026 03:20:12 +0000
Message-ID: <608326.patch.95a88eb45619@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/95a88eb45619baaadf7003a192a955a152b0538f
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032012.Gljp4XzvyFL-AsGQGzPjhXKnUCBjtwzG5VUW2mIu7Yk@z>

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
