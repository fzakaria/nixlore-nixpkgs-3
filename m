From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.2 -> 1.5.3
Date: Tue, 10 Apr 2018 17:21:02 +0000
Message-ID: <38693.c380180586@nixpkgs.nixlore.dev>
In-Reply-To: <38693@nixpkgs.nixlore.dev>
References: <38693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38693#issuecomment-380180586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38693&attempt_id=3a5ae4d3-0cf6-4fdc-b362-47f3527e0e8a)

The following builds were skipped because they don't evaluate on x86_64-darwin: syncplay

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
