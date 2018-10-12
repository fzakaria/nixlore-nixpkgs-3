From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcppt: 2.5.0 -> 2.9.0
Date: Fri, 12 Oct 2018 21:41:26 +0000
Message-ID: <48257.c429470550@nixpkgs.nixlore.dev>
In-Reply-To: <48257@nixpkgs.nixlore.dev>
References: <48257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48257#issuecomment-429470550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48257&attempt_id=07aff5e5-403b-4f5a-bf2e-c58f3644447e)

The following builds were skipped because they don't evaluate on x86_64-darwin: fcppt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
