From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Thu, 11 Oct 2018 13:11:21 +0000
Message-ID: <48188.c428949387@nixpkgs.nixlore.dev>
In-Reply-To: <48188@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#issuecomment-428949387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48188&attempt_id=c240ab80-951c-4abf-80ed-c91639299248)

The following builds were skipped because they don't evaluate on aarch64-linux: httping

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
