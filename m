From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sun, 21 Jan 2018 10:35:50 +0000
Message-ID: <33219.c359238547@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359238547
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the same bug we've encountered in https://github.com/rycee/home-manager/issues/183. The issue I believe – as a non-zsh user who actually doesn't know what he's talking about – is caused by setting the system session variables in `/etc/zshenv` (which is sourced by each instance) and not `/etc/zprofile` (which is only sourced by login shells). Thus I think the fix is to move the

```sh
. ${config.system.build.setEnvironment}
```

line in `nixos/modules/programs/zsh/zsh.nix` a bit further down to sit above the `${cfge.loginShellInit}` line.
