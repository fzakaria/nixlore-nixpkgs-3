From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: new service for existing package
Date: Wed, 20 Feb 2019 22:12:50 +0000
Message-ID: <55953.rc258699494@nixpkgs.nixlore.dev>
In-Reply-To: <55953.rc258683700@nixpkgs.nixlore.dev>
References: <55953@nixpkgs.nixlore.dev> <55953.rc258683700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55953#discussion_r258699494
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/beanstalkd.nix b/nixos/tests/beanstalkd.nix
> @@ -0,0 +1,45 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:
> +
> +let
> +  produce = pkgs.writeScript "produce.py" ''
> +    #! ${pkgs.python2}/bin/python

You can also get rid of nix-shell entirely, by using this shebang:
```
#!${pkgs.python3.withPackages (p: [p.beanstalkc])}/bin/python
```
