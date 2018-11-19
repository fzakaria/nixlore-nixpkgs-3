From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.2.1.0 -> 9.2.4.0
Date: Mon, 19 Nov 2018 12:36:03 +0000
Message-ID: <50716.c439878695@nixpkgs.nixlore.dev>
In-Reply-To: <50716@nixpkgs.nixlore.dev>
References: <50716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50716#issuecomment-439878695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50716&attempt_id=7c1d903a-3253-4133-98e3-539c2189c54e)

The following builds were skipped because they don't evaluate on aarch64-linux: jruby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
