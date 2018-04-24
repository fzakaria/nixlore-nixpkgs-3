From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima-ecl: Disable failing tests
Date: Tue, 24 Apr 2018 09:37:39 +0000
Message-ID: <39398.c383868957@nixpkgs.nixlore.dev>
In-Reply-To: <39398@nixpkgs.nixlore.dev>
References: <39398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39398#issuecomment-383868957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39398&attempt_id=79b15fdf-1847-4258-ad49-afdfbe0343fe)

The following builds were skipped because they don't evaluate on x86_64-darwin: maxima-ecl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
