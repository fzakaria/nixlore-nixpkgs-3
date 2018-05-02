From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfgrep: 2.0.1 -> 2.1.0
Date: Wed, 02 May 2018 18:45:57 +0000
Message-ID: <39875.c386080905@nixpkgs.nixlore.dev>
In-Reply-To: <39875@nixpkgs.nixlore.dev>
References: <39875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39875#issuecomment-386080905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39875&attempt_id=79cdf5ce-3977-495d-ac23-2408355cc952)

The following builds were skipped because they don't evaluate on x86_64-darwin: pdfgrep

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
