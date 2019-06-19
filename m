From: "bobot" <bobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Wed, 19 Jun 2019 12:31:21 +0000
Message-ID: <63494.r251656458@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#pullrequestreview-251656458
X-GitHub-Login: bobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for making maintaining the Frama-C package!

If your are interested here a `setupHook` for allowing to load installed external Frama-C plugins:

```
        setupHook = pkgs.writeText "setupHook.sh" ''
          addFramaCPath () {
            if test -d "''$1/lib/frama-c/plugins"; then
              export FRAMAC_PLUGIN="''${FRAMAC_PLUGIN}''${FRAMAC_PLUGIN:+:}''$1/lib/frama-c/plugins"
              export OCAMLPATH="''${OCAMLPATH}''${OCAMLPATH:+:}''$1/lib/frama-c/plugins"
            fi

            if test -d "''$1/lib/frama-c"; then
              export OCAMLPATH="''${OCAMLPATH}''${OCAMLPATH:+:}''$1/lib/frama-c"
            fi

            if test -d "''$1/share/frama-c/"; then
              export FRAMAC_EXTRA_SHARE="''${FRAMAC_EXTRA_SHARE}''${FRAMAC_EXTRA_SHARE:+:}''$1/share/frama-c"
            fi

          }

          addEnvHooks "$targetOffset" addFramaCPath
        '';
```

One strange point during the installation of frama-c plugins is:

```
               installPhase = ''
                       make install prefix=$out
```
