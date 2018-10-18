From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-movie-reborn: init at 3.2.10
Date: Thu, 18 Oct 2018 01:20:28 +0000
Message-ID: <48651.c430842723@nixpkgs.nixlore.dev>
In-Reply-To: <48651@nixpkgs.nixlore.dev>
References: <48651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48651#issuecomment-430842723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48651&attempt_id=cfe72a3a-7bc9-4dfe-aed6-ec594e7124cd)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-movie-reborn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
