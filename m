From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tsun doesn't start up
Date: Sun, 31 May 2020 08:11:41 +0000
Message-ID: <88046.c636438114@nixpkgs.nixlore.dev>
In-Reply-To: <88046@nixpkgs.nixlore.dev>
References: <88046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88046#issuecomment-636438114
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, it is a bit confusing, but seems you need nodejs as well, this works for me:
>
> ```
> nix-shell -p nodejs nodePackages.typescript nodePackages.tsun --run tsun
> ```
>
> It seems without nodejs it won't setup the `NODE_PATH` which is used for the modules to be found.

In `nix-shell` this works for me. But when I have all this in my `configuration.nix` and install a new generation, `tsun` fails with the same error as before.

I've tried having
``` nix
    tsun = super.tsun.override {
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postInstall = ''
      wrapProgram "$out/bin/tsun" \
        --prefix PATH : ${stdenv.lib.makeBinPath [ super.typescript nodejs ]}
    '';
    };
```
in `pkgs/development/node-packages/default.nix` but then I get
``` sh
[brian@leungbk-nixos:~]$ tsun
internal/modules/cjs/loader.js:969
  throw err;
  ^

Error: Cannot find module 'typescript'
Require stack:
- /nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/src/register.js
- /nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/tsun.js
- /nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/tsun
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:966:15)
    at Function.Module._load (internal/modules/cjs/loader.js:842:27)
    at Module.require (internal/modules/cjs/loader.js:1026:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at Object.<anonymous> (/nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/src/register.js:3:10)
    at Module._compile (internal/modules/cjs/loader.js:1138:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1158:10)
    at Module.load (internal/modules/cjs/loader.js:986:32)
    at Function.Module._load (internal/modules/cjs/loader.js:879:14)
    at Module.require (internal/modules/cjs/loader.js:1026:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/src/register.js',
    '/nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/tsun.js',
    '/nix/store/ka3fbf0b52snsvs8mzdz3q6dbhap8shr-node_tsun-0.5.0/lib/node_modules/tsun/bin/tsun'
  ]
}
```
after installing from `configuration.nix`.
