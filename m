From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Fri, 20 Jul 2018 15:19:50 +0000
Message-ID: <43853.c406633095@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-406633095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43853&attempt_id=97a52a58-938e-4e7b-90c4-ef21404d6742)

The following builds were skipped because they don't evaluate on x86_64-darwin: singular

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
