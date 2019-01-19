From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: reorganize package and its extensions
Date: Sat, 19 Jan 2019 14:35:46 +0000
Message-ID: <54319.c455785595@nixpkgs.nixlore.dev>
In-Reply-To: <54319@nixpkgs.nixlore.dev>
References: <54319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54319#issuecomment-455785595
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'll show a few "override" example, for those who want to do that.~~

~~1. Update 1 plugin:~~
```
self: super: {
    postgresqlPackages = super.postgresqlPackages // {
        pg_repack = super.postgresqlPackages.pg_repack.overrideAttrs (_: {
            name = "pg_repack-v20181024";
            src = self.fetchzip {
                url = "https://github.com/reorg/pg_repack/archive/923fa2f3c709a506e111cc963034bf2fd127aa00.tar.gz";
                sha256 = "17k6hq9xaax87yz79j773qyigm4fwk8z4zh5cyp6z0sxnwfqxxw5";
            };
        });
    };
}
```
~~2. Create 2 PGs, one with plugin update, another with old version of plugin:~~
```
    postgresql_production = self.postgresql.withPackages (ps: with ps; [
        pg_repack
    ]);

    postgresql_testing = self.postgresql.withPackages (ps: with ps; [
        pg_repack-v20181024
    ]);

    postgresqlPackages = super.postgresqlPackages // {
        pg_repack-v20181024 = super.postgresqlPackages.pg_repack.overrideAttrs (_: {
            name = "pg_repack-v20181024";
            src = self.fetchzip {
                url = "https://github.com/reorg/pg_repack/archive/923fa2f3c709a506e111cc963034bf2fd127aa00.tar.gz";
                sha256 = "17k6hq9xaax87yz79j773qyigm4fwk8z4zh5cyp6z0sxnwfqxxw5";
            };
        });
    };
```
~~3. Same, but lock plugins for one of postgresqls in such a way, that other overlays don't affect this. In fact, it is still possible to override, but becomes more tricky~~
```
    postgresql_production' = self.postgresql.override {
        this = self.postgresql_production';
        # 'extends' provide a pristine view of plugins, with whitelist overrides 
        postgresqlPackages = self.postgresql.pkgs.extend (_: plugins: {
            pg_similarity = plugins.pg_similarity.override { gcc = self.gcc8; };
        });
    };
    postgresql_production = self.postgresql_production'.withPackages (ps: with ps; [
        pg_repack  # default
        pg_similarity  # extended (overriden)
    ]);

    postgresql_testing = self.postgresql.withPackages (ps: with ps; [
        pg_repack  # overriden
        pg_similarity # default
    ]);

    postgresqlPackages = super.postgresqlPackages // {
        pg_repack = super.postgresqlPackages.pg_repack.overrideAttrs (_: {
            name = "pg_repack-v20181024";
            src = self.fetchzip {
                url = "https://github.com/reorg/pg_repack/archive/923fa2f3c709a506e111cc963034bf2fd127aa00.tar.gz";
                sha256 = "17k6hq9xaax87yz79j773qyigm4fwk8z4zh5cyp6z0sxnwfqxxw5";
            };
        });
    };
```
~~4. Override plugins only for postgresql 11~~
```
    postgresql_testing = self.postgresql.withPackages (ps: with ps; [
        pg_repack
        pg_similarity
    ]);

    postgresql_11 = super.postgresql_11.override { postgresqlPackages = self.postgresql_11.pkgs; } // {
        pkgs = super.postgresql_11.pkgs // {
            pg_repack = super.postgresqlPackages.pg_repack.overrideAttrs (_: {
                name = "pg_repack-v20181024";
                src = self.fetchzip {
                    url = "https://github.com/reorg/pg_repack/archive/923fa2f3c709a506e111cc963034bf2fd127aa00.tar.gz";
                    sha256 = "17k6hq9xaax87yz79j773qyigm4fwk8z4zh5cyp6z0sxnwfqxxw5";
                };
            });
        };
    };
    pg11_with_plugins = self.postgresql_11.withPackages (ps: with ps; [
        pg_repack
        pg_similarity
    ]);
```

~~@nbp does this look sane?~~
EDIT: these examples are no longer valid.
