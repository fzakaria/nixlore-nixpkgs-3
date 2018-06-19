From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.0 -> 2.4.1
Date: Tue, 19 Jun 2018 06:24:21 +0000
Message-ID: <42209.c398287967@nixpkgs.nixlore.dev>
In-Reply-To: <42209@nixpkgs.nixlore.dev>
References: <42209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42209#issuecomment-398287967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42209&attempt_id=3ac9d214-db47-4b01-aef2-f59b0e7cbd0f)

The following builds were skipped because they don't evaluate on x86_64-darwin: smcroute

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
