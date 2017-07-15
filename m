From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Sat, 15 Jul 2017 12:01:23 +0000
Message-ID: <27215.c315529673@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-315529673
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed breaks `nix-shell` on macOS X (version 10.11), which comes with bash-3.2. The following error messages appear:
```
bash: local: -n: invalid option
local: usage: local name[=value] ...
bash: local: -n: invalid option
local: usage: local name[=value] ...
bash: failureHooks: command not found
```

However, this is indeed fixed by installing a newer bash, running, e.g., `nix-env -iA nixpkgs.bashInteractive`. Installing plain `nixpkgs.bash` also solves the issue, but provides a rather unfriendly shell.

Maybe `nix-shell` itself could check the bash version and provide an error message a little bit more friendly.
