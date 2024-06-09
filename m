From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 09 Jun 2024 22:07:02 +0000
Message-ID: <6227.c2156810534@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-2156810534
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
```nix
{ pkgs ? import <nixpkgs> {}
}:

pkgs.runCommand "example" {} ''
  # Ensure that /usr/bin/env exists in our build sandbox
  mkdir -m 0755 -p /usr/bin && ln -sfn "${pkgs.coreutils}/bin/env" /usr/bin/env

  # Perform whatever build steps you want here
  mkdir -p $out && cd $out
  ${./some-script-that-uses-usr-bin-env.sh}
''
```
This allows you to run scripts that use `#!/usr/bin/env bash` or similar shebangs without patching them.

This could also be turned into a hook:
```nix
{ pkgs ? import <nixpkgs> {}
}:
let
  usrBinEnvHook = pkgs.makeSetupHook { name = "usr-bin-env-hook"; } (pkgs.writeText "create-usr-bin-env.sh" ''
    mkdir -m 0755 -p /usr/bin
    ln -sfn "${pkgs.coreutils}/bin/env" /usr/bin/env
  '');
in
pkgs.runCommand "example" { buildInputs = [ usrBinEnvHook ]; } ''
  mkdir -p $out && cd $out
  ${./some-script-that-uses-usr-bin-env.sh}
''
```
So I guess a relevant question here is whether we would want this hook to be part of nixpkgs (for example pkgs.usrBinEnvHook).
