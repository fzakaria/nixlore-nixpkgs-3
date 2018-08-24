From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firehol: 3.1.5 -> 3.1.6
Date: Fri, 24 Aug 2018 18:03:47 +0000
Message-ID: <45598.c415836989@nixpkgs.nixlore.dev>
In-Reply-To: <45598@nixpkgs.nixlore.dev>
References: <45598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45598#issuecomment-415836989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45598&attempt_id=426a9fa5-9d55-42c7-8c06-728bff7df3fd)

The following builds were skipped because they don't evaluate on x86_64-darwin: firehol

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
