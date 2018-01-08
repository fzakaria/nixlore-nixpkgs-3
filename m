From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedometer: init at 2.8
Date: Mon, 08 Jan 2018 20:14:10 +0000
Message-ID: <33627.c356082670@nixpkgs.nixlore.dev>
In-Reply-To: <33627@nixpkgs.nixlore.dev>
References: <33627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33627#issuecomment-356082670
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two wrapper scripts. One of them works:
```
#! /nix/store/ski5znw2b8bj5qnsncrcq6128hkrwgvq-bash-4.4-p12/bin/bash -e
export PATH='/nix/store/9n2npaz7xy8b4q0a8k28nr3sjzfy625i-python-2.7.14/bin:/nix/store/jw95yh771yqpqkzwr1f6vkwm2790cknv-speedometer-2.8/bin:/nix/store/vq33bxxy9hyv2cj7w0sxlhg3rj0px0kc-python2.7-setuptools-36.7.1/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/jw95yh771yqpqkzwr1f6vkwm2790cknv-speedometer-2.8/bin/.speedometer-wrapped"  "${extraFlagsArray[@]}" "$@"
```

And one of them doesn't.
```
#! /nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash -e
export PATH='/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin:/nix/store/rya13rvcr49p2hsnv099143dh7rwam6m-speedometer-2.8/bin:/nix/store/i5ig950zqwln4qi8wfaivgp3bjzzl3jz-python2.7-setuptools-38.2.5/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/rya13rvcr49p2hsnv099143dh7rwam6m-speedometer-2.8/bin/.speedometer-wrapped"  "${extraFlagsArray[@]}" "$@"
```

As far as I can tell, they're identical, but bash fails out at the `export PATH`.
