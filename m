From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matcha: 2018-10-21 -> 2018-10-30
Date: Tue, 30 Oct 2018 02:47:12 +0000
Message-ID: <49433.c434152429@nixpkgs.nixlore.dev>
In-Reply-To: <49433@nixpkgs.nixlore.dev>
References: <49433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49433#issuecomment-434152429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49433&attempt_id=d499c1bb-3165-4461-af2a-4e3327627447)

The following builds were skipped because they don't evaluate on x86_64-darwin: matcha

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
