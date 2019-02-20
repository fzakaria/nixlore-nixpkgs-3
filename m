From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: new service for existing package
Date: Wed, 20 Feb 2019 21:55:36 +0000
Message-ID: <55953.rc258693831@nixpkgs.nixlore.dev>
In-Reply-To: <55953.rc258683700@nixpkgs.nixlore.dev>
References: <55953@nixpkgs.nixlore.dev> <55953.rc258683700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55953#discussion_r258693831
X-GitHub-Login: aanderse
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

The beanstalkc page said python 2 only so thanks for pointing that out. I'll update beanstalkc in nixpkgs to support python 3.

I had an issue with using nix-shell... I'll try again and report back.
