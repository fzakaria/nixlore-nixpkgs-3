From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.efl: 1.20.6 -> 1.20.7
Date: Tue, 20 Mar 2018 08:02:13 +0000
Message-ID: <37416.c374507954@nixpkgs.nixlore.dev>
In-Reply-To: <37416@nixpkgs.nixlore.dev>
References: <37416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37416#issuecomment-374507954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37416&attempt_id=fd107518-8660-4760-a52f-f366fa8eb040)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.efl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
