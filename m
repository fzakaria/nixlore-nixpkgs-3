From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.38 -> 6.0.40
Date: Sun, 20 May 2018 21:31:13 +0000
Message-ID: <40836.c390514363@nixpkgs.nixlore.dev>
In-Reply-To: <40836@nixpkgs.nixlore.dev>
References: <40836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40836#issuecomment-390514363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40836&attempt_id=77dca3bd-32e6-4c0f-9213-af6f2fe7e56f)

The following builds were skipped because they don't evaluate on x86_64-darwin: praat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
