From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.2.2 -> 18.3.0
Date: Fri, 23 Mar 2018 04:50:29 +0000
Message-ID: <37683.c375544340@nixpkgs.nixlore.dev>
In-Reply-To: <37683@nixpkgs.nixlore.dev>
References: <37683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37683#issuecomment-375544340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37683&attempt_id=72caf854-cfc9-4fa3-80f6-f1698940694b)

The following builds were skipped because they don't evaluate on x86_64-darwin: smplayer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
