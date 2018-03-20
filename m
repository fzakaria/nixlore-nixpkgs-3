From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-authenticator: 1.03 -> 1.05
Date: Tue, 20 Mar 2018 10:25:46 +0000
Message-ID: <37429.c374546966@nixpkgs.nixlore.dev>
In-Reply-To: <37429@nixpkgs.nixlore.dev>
References: <37429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37429#issuecomment-374546966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37429&attempt_id=a6386cf0-e959-49d5-8f2f-76e819050ffc)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-authenticator

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
