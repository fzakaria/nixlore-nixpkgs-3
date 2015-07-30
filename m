From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [feature request] mysql_fdw for postgresql
Date: Thu, 30 Jul 2015 14:42:25 +0000
Message-ID: <9054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9054
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles You're listed as maintainer for postgresql.

Have you ever tried to add support for third-party extensions such as [mysql_fdw](https://github.com/EnterpriseDB/mysql_fdw)? I can build mysql_fdw easily enough. But I can't seem to get postgres to load an extension from somewhere other than its compile-time prefix (e.g. /nix/store/xxx-postgres/share/extension/mysql_fdw.sql).

So instead I modified the postgres derivation to compile mysql_fdw and install it right into `$out` as shown below, but this means any additional extensions, or debugging of the derivation, requires rebuilding all of postgres, and I can no longer fetch from nixpkgs' binary cache.

Any suggestions?

Thanks

``` nix
postgresql-plus = overrideDerivation nixpkgs.postgresql94 (attrs: rec {
  buildInputs = attrs.buildInputs ++ [ nixpkgs.mysql55 ];

  mysql_fdw = fetchgit {
    url = "https://github.com/EnterpriseDB/mysql_fdw";
    rev = "bc24ec02005c0702bf1831be664af49ecba1e3f7"; # master @ 2015-07-29
    sha256 = "1g6n2rn8k02fl5a9jkbmnvq4sg9sc5j15997n8p36nl7ymsbhzwh";
  };

  postInstall = ''
    cp -r "${mysql_fdw}" mysql_fdw
    chmod -R u+w mysql_fdw
    (
    cd mysql_fdw
    sed -i 's,^PG_CPPFLAGS +=.*,PG_CPPFLAGS += -D _MYSQL_LIBNAME=\\"${nixpkgs.mysql55}/lib/libmysqlclient$(DLSUFFIX)\\",' Makefile
    PATH="$out/bin:$PATH"
    make install USE_PGXS=1
    )
  '';
});
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9054
