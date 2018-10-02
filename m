From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unifi updates
Date: Tue, 02 Oct 2018 22:12:24 +0000
Message-ID: <47620.c426448062@nixpkgs.nixlore.dev>
In-Reply-To: <47620@nixpkgs.nixlore.dev>
References: <47620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47620#issuecomment-426448062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47620&attempt_id=b4e28f3c-7c2b-422b-9059-22c28e05b41e)

The following builds were skipped because they don't evaluate on x86_64-linux: unifiStable, unifiTesting

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
