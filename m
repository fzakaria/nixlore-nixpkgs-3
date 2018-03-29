From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.0.8 -> 2.2.2
Date: Thu, 29 Mar 2018 19:29:13 +0000
Message-ID: <38064.c377346312@nixpkgs.nixlore.dev>
In-Reply-To: <38064@nixpkgs.nixlore.dev>
References: <38064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38064#issuecomment-377346312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38064&attempt_id=8471c4cc-bee4-49ab-9bd3-8cf0f659829d)

The following builds were skipped because they don't evaluate on x86_64-darwin: oidentd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
