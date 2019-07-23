From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsboat broken in single-user mode
Date: Tue, 23 Jul 2019 22:31:55 +0000
Message-ID: <60845.c514407761@nixpkgs.nixlore.dev>
In-Reply-To: <60845@nixpkgs.nixlore.dev>
References: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845#issuecomment-514407761
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting - I didn't actually enable sandbox, and I thought it is not possible to use if nix does not have root privileges ([per manual](https://nixos.org/nix/manual/#sec-conf-file)).

Anyway, I tried explicitly disabling it both by adding `--option sandbox false` on command line and adding ~~`sandbox = false` to `~/.config/nix/nix.conf`~~ [_see edit below_], yet `nix-info` still reports it as being enabled for some reason, and newsboat doesn't build.

So there are two questions here:
- ~~why `nix-info` reports sandbox as `yes` if I don't have it enabled and/or have overridden it on command line (`nix-shell --option sandbox false -p nix-info --run "nix-info -m"`.)~~
- ~~how else can I verify it is/isn't using sandbox to build newsboat?~~

EDIT:
The content of `~/.config/nix/nix.conf` was `#sandbox = true` (with comment sign) - nix-info reported sandbox as enabled; I have changed it to `sandbox = false` but apparently forgot to save the file. With `sandbox = false` nix-info correctly reports it being disabled.

With either setting, newsboat doesn't build in my environment (Fedora); perhaps its some Linux vs Mac (or Fedora vs Mac) impurity.
