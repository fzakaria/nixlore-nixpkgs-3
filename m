From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] range-v3: 0.3.7 -> 0.4.0
Date: Thu, 18 Oct 2018 21:59:08 +0000
Message-ID: <48685.c431178419@nixpkgs.nixlore.dev>
In-Reply-To: <48685@nixpkgs.nixlore.dev>
References: <48685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48685#issuecomment-431178419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48685&attempt_id=a625556b-41fb-42e7-9a0c-c92a9375c602)

The following builds were skipped because they don't evaluate on x86_64-darwin: tdesktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
