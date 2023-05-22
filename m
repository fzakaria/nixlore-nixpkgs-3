From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn package pins nodes 8 and ignores node 10 installed via default.nix
Date: Mon, 22 May 2023 20:12:06 +0000
Message-ID: <53820.c1557902284@nixpkgs.nixlore.dev>
In-Reply-To: <53820@nixpkgs.nixlore.dev>
References: <53820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53820#issuecomment-1557902284
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who usese @jaredramirez's trick, it is broken after this change: https://github.com/NixOS/nixpkgs/commit/4369da19c9f1904fda639b4645c46335cf04984d:

```
$ nix-shell -p '(pkgs.yarn.override { nodejs = null; })'
error: value is null while a set was expected

       at /nix/store/gl5k534l2h2msyd38i179zfpxfid1hjm-h2mn9hkw60rhlv4fyhz287127dim9r01-source/pkgs/development/tools/yarn/default.nix:38:17:

           37|     maintainers = with maintainers; [ offline screendriver marsam ];
           38|     platforms = nodejs.meta.platforms;
             |                 ^
           39|   };
(use '--show-trace' to show detailed location information)
```

The fix I'm using is to also override `meta.platforms`:

```
$ nix-shell -p '(pkgs.yarn.override { nodejs = null; }).overrideAttrs (oldAttrs: { meta.platforms = nodejs.meta.platforms; })'
```
