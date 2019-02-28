From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.0-1 -> 1.1.1-1
Date: Thu, 28 Feb 2019 02:04:00 +0000
Message-ID: <56149.c468106668@nixpkgs.nixlore.dev>
In-Reply-To: <56149@nixpkgs.nixlore.dev>
References: <56149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56149#issuecomment-468106668
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error while trying to build this on both NixOS 18.09 and 19.03:

```
error: Package ‘4store-1.1.6’ in /nix/store/wf5dr000ld3s35fvadrb0fjj8kq2ra7b-unixos-19.09pre170705.1233c8d9e9b/unixos/pkgs/servers/http/4store/default.nix:44 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

I tried to set allowBroken to true, which led to me needing to accept an Android Studio license agreement, which led to an unsupported platform (which I didn't try to bypass since I assumed I was already pretty far down the rabbit hole).

EDIT: I am relatively new to contributing to NixOS so this might be a problem on my side, but I've built other yet-to-be-merged packages in the past without problem, especially without encountering broken packages.
