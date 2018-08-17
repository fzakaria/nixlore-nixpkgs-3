From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.1 -> 23.2
Date: Fri, 17 Aug 2018 02:33:28 +0000
Message-ID: <45169.c413740178@nixpkgs.nixlore.dev>
In-Reply-To: <45169@nixpkgs.nixlore.dev>
References: <45169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45169#issuecomment-413740178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45169&attempt_id=bc5d3ae9-5578-4ad2-aea5-d848df6bcabd)

The following builds were skipped because they don't evaluate on x86_64-darwin: psmisc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
