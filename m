From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.1 -> 18.2
Date: Fri, 23 Mar 2018 05:05:41 +0000
Message-ID: <37685.c375546308@nixpkgs.nixlore.dev>
In-Reply-To: <37685@nixpkgs.nixlore.dev>
References: <37685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37685#issuecomment-375546308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37685&attempt_id=89c6b19a-92ea-4397-80cf-b4f706e7a7e4)

The following builds were skipped because they don't evaluate on x86_64-darwin: snd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
