From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatrace: 0.12 -> 0.13
Date: Wed, 28 Mar 2018 14:16:52 +0000
Message-ID: <37999.c376902914@nixpkgs.nixlore.dev>
In-Reply-To: <37999@nixpkgs.nixlore.dev>
References: <37999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37999#issuecomment-376902914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37999&attempt_id=99ab60f8-eaaf-4211-9284-484ff63a5e26)

The following builds were skipped because they don't evaluate on x86_64-darwin: fatrace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
