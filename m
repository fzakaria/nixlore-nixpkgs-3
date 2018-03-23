From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.3 -> 5.4
Date: Fri, 23 Mar 2018 04:00:28 +0000
Message-ID: <37681.c375537783@nixpkgs.nixlore.dev>
In-Reply-To: <37681@nixpkgs.nixlore.dev>
References: <37681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37681#issuecomment-375537783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37681&attempt_id=a67cb7d4-e7a5-4e5b-8bd3-2173dd1862ce)

The following builds were skipped because they don't evaluate on x86_64-darwin: rawtherapee

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
