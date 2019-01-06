From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warning: name collision in input Nix expressions, skipping
Date: Sun, 06 Jan 2019 08:12:47 +0000
Message-ID: <53482.c451723664@nixpkgs.nixlore.dev>
In-Reply-To: <53482@nixpkgs.nixlore.dev>
References: <53482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53482#issuecomment-451723664
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution was provided by @danbst on [discourse.nixos.org](https://discourse.nixos.org/t/warning-name-collision-in-input-nix-expressions-skipping/1831)
Seems nixos channel was added for non-root user, and nix-env doesn’t know which nixos channel to use - root or non-root. 

The fix is to remove the nixos channel from non-root user fixes the problem.
```sh
user@nixos ~ $ nix-channel --remove nixos
```

Note: I don't remember adding any nixos channel to non-root user.
