From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: new service for existing package
Date: Thu, 21 Feb 2019 02:27:11 +0000
Message-ID: <55953.rc258758718@nixpkgs.nixlore.dev>
In-Reply-To: <55953.rc258683700@nixpkgs.nixlore.dev>
References: <55953@nixpkgs.nixlore.dev> <55953.rc258683700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55953#discussion_r258758718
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

Awesome that worked! Will replace with python3 when https://github.com/NixOS/nixpkgs/pull/56117 is merged.
