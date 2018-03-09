From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Fri, 09 Mar 2018 23:59:18 +0000
Message-ID: <35587.c371979374@nixpkgs.nixlore.dev>
In-Reply-To: <35587@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#issuecomment-371979374
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, so for anyone reading this (and maybe a future PR), to install things like `cargo install cargo-edit` (which has a dependency on openssl) when using plain NixOS itself I had to do:

```
  environment.variables = {
    PKG_CONFIG_PATH = [
      "${pkgs.openssl.dev}/lib/pkgconfig"
    ];
  };
```

Note: this has the effect of inserting the custom ones onto the default `$PKG_CONFIG_PATH`.

I think I just got confused between `nix-shell` and plain NixOS
