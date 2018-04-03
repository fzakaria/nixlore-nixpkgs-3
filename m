From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Tue, 03 Apr 2018 10:34:12 +0000
Message-ID: <38369.c378205016@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378205016
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some success re-wrapping postgresql in a new build environment. You need to call `CREATE EXTENSION` etc to actually install your extensions though, so you could probably add that as a shell hook?

```nix
{
  mypg = let pg = postgresql; in pkgs.buildEnv {
    name = "my-postgresql";
    paths = [ pg pg.lib ] ++ [
      # your extensions here
    ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild =
        ''
          rm $out/bin
          mkdir -p $out/bin
          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl,initdb,createdb}
          wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
        '';
  };
}
```
