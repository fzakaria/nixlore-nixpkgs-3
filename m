From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.5.17 -> 0.6.1
Date: Sun, 14 Oct 2018 12:33:30 +0000
Message-ID: <48397.c429622750@nixpkgs.nixlore.dev>
In-Reply-To: <48397@nixpkgs.nixlore.dev>
References: <48397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48397#issuecomment-429622750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48397&attempt_id=d9c5ef54-2ab6-4ac6-b304-5d31d2cf5131)

The following builds were skipped because they don't evaluate on aarch64-linux: rambox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
