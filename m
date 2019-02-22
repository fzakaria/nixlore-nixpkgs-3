From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: update test to use python3 instead of python2
Date: Fri, 22 Feb 2019 19:40:32 +0000
Message-ID: <56217.rc259484650@nixpkgs.nixlore.dev>
In-Reply-To: <56217.patch.c5ddcfe69f31@nixpkgs.nixlore.dev>
References: <56217@nixpkgs.nixlore.dev> <56217.patch.c5ddcfe69f31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56217#discussion_r259484650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/beanstalkd.nix b/nixos/tests/beanstalkd.nix
> @@ -2,22 +2,22 @@ import ./make-test.nix ({ pkgs, lib, ... }:
> [...]
> -    queue.put('this is another job')
> +    queue.put(b'this is a job')
> +    queue.put(b'this is another job')
>    '';
>  
>    consume = pkgs.writeScript "consume.py" ''
> -    #!${pkgs.python2.withPackages (p: [p.beanstalkc])}/bin/python
> +    #!${pkgs.python3.withPackages (p: [p.beanstalkc])}/bin/python

same here. I suggest you move the `pkgs.python2.withPackages (p: [p.beanstalkc])` as `pythonEnv` to a `let .. in`
