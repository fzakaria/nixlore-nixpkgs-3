From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: ran update-runtime.py
Date: Thu, 25 Oct 2018 09:00:35 +0000
Message-ID: <49095.c432971620@nixpkgs.nixlore.dev>
In-Reply-To: <49095@nixpkgs.nixlore.dev>
References: <49095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49095#issuecomment-432971620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49095&attempt_id=d22bfc0d-45e8-4e68-97cf-aab1176e3383)

The following builds were skipped because they don't evaluate on aarch64-linux: steam

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
