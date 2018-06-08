From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.8.1 -> 0.8.2
Date: Fri, 08 Jun 2018 06:22:52 +0000
Message-ID: <41658.c395660274@nixpkgs.nixlore.dev>
In-Reply-To: <41658@nixpkgs.nixlore.dev>
References: <41658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41658#issuecomment-395660274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41658&attempt_id=a450f6ac-780d-4ad4-b143-c3dd54c295cc)

The following builds were skipped because they don't evaluate on x86_64-darwin: securefs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
