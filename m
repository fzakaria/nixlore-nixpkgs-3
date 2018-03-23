From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yate: 5.4.2 -> 6.0.0
Date: Fri, 23 Mar 2018 16:19:34 +0000
Message-ID: <37705.c375720047@nixpkgs.nixlore.dev>
In-Reply-To: <37705@nixpkgs.nixlore.dev>
References: <37705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37705#issuecomment-375720047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37705&attempt_id=4daebe1a-93d3-4e45-bbd8-2c5c863fa94b)

The following builds were skipped because they don't evaluate on x86_64-darwin: yate

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
