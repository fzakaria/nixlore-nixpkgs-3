From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cx_oracle: fix dlopen, patchelf and fix library path for oracle-instantclient binaries
Date: Thu, 17 May 2018 19:28:13 +0000
Message-ID: <40695.c389981433@nixpkgs.nixlore.dev>
In-Reply-To: <40695@nixpkgs.nixlore.dev>
References: <40695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40695#issuecomment-389981433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40695&attempt_id=fd058bc9-683f-43a5-bcf1-315d13650b15)

Attempted: python

The following builds were skipped because they don't evaluate on aarch64-linux: oracle-instantclient

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/pqby5j0dwxz3bzh0gpqlfrjvvb614r2b-python-2.7.14
```
