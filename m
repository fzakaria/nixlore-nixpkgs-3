From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvcd: init at 0.1.4
Date: Tue, 15 Jan 2019 04:07:55 +0000
Message-ID: <53947.c454260641@nixpkgs.nixlore.dev>
In-Reply-To: <53947@nixpkgs.nixlore.dev>
References: <53947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53947#issuecomment-454260641
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks for the merge!

@worldofpeace I understood this, but when I try to use ``nix-build`` I get a confusing error message. Likely I'm doing something dumb...

``` 
$ nix-build -I nixpkgs=. -p "python3.withPackages(ps: with ps; [ pyvcd ])"
these derivations will be built:
  /nix/store/57x6z6360valwawys7dw387w2wac1sqw-python3-3.7.2-env.drv
  /nix/store/l3qv1nlaavy6llv0k4b2863fz3mdqbgz-shell.drv
building '/nix/store/57x6z6360valwawys7dw387w2wac1sqw-python3-3.7.2-env.drv'...
created 245 symlinks in user environment
building '/nix/store/l3qv1nlaavy6llv0k4b2863fz3mdqbgz-shell.drv'...
builder for '/nix/store/l3qv1nlaavy6llv0k4b2863fz3mdqbgz-shell.drv' failed to produce output path '/nix/store/vx5y03618gf3hwn94fa2lyry3nmd40fa-shell'
error: build of '/nix/store/l3qv1nlaavy6llv0k4b2863fz3mdqbgz-shell.drv' failed
```
