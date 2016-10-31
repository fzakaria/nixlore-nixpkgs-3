From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Mon, 31 Oct 2016 21:11:29 +0000
Message-ID: <19785.c257421833@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-257421833
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, I got it. The problem is that `TERMINFO_DIRS` is set [here](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/programs/environment.nix#L37) and the corresponding `export TERMINFO_DIRS=...` is executed inside login shell, thus, login shell process itself doesn't have `TERMINFO_DIRS` in its own environment.

I added this to `configuration.nix`:

``` nix
environment.sessionVariables = {
  TERMINFO_DIRS = "/run/current-system/sw/share/terminfo";
};
```

And it works now.

 I'm not quite certain how to proceed with pull request since I don't understand the purpose of `profileRelativeEnvVars` and why `TERMINFO_DIRS` was put there and not in `variables`.
