From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exrdisplay: 2.2.0 -> 2.2.1
Date: Wed, 21 Mar 2018 06:26:19 +0000
Message-ID: <37536.c374843688@nixpkgs.nixlore.dev>
In-Reply-To: <37536@nixpkgs.nixlore.dev>
References: <37536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37536#issuecomment-374843688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37536&attempt_id=9c1d0318-1cee-482a-8e69-6210f465908b)

The following builds were skipped because they don't evaluate on x86_64-darwin: exrdisplay

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
