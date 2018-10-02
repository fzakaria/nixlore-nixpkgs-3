From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unifi updates
Date: Tue, 02 Oct 2018 22:12:13 +0000
Message-ID: <47620.c426448007@nixpkgs.nixlore.dev>
In-Reply-To: <47620@nixpkgs.nixlore.dev>
References: <47620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47620#issuecomment-426448007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47620&attempt_id=3ec52568-c9f7-477e-8c9c-dfceac1cef9c)

The following builds were skipped because they don't evaluate on x86_64-darwin: unifiStable, unifiTesting

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
