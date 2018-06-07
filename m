From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-therapist: fix build
Date: Thu, 07 Jun 2018 09:29:24 +0000
Message-ID: <41621.c395355828@nixpkgs.nixlore.dev>
In-Reply-To: <41621@nixpkgs.nixlore.dev>
References: <41621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41621#issuecomment-395355828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41621&attempt_id=44df229a-7c2b-4f43-bc11-9cb3ce4e5129)

The following builds were skipped because they don't evaluate on x86_64-darwin: dwarf-therapist

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
