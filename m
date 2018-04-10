From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.1.0 -> 18.3.0
Date: Tue, 10 Apr 2018 20:24:40 +0000
Message-ID: <38700.c380234836@nixpkgs.nixlore.dev>
In-Reply-To: <38700@nixpkgs.nixlore.dev>
References: <38700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38700#issuecomment-380234836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38700&attempt_id=c86dca7b-558b-40b2-9395-60ddab5a633a)

The following builds were skipped because they don't evaluate on x86_64-darwin: smtube

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
