From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 5.1.0 -> 5.2.0
Date: Fri, 24 Aug 2018 06:52:56 +0000
Message-ID: <45550.c415668985@nixpkgs.nixlore.dev>
In-Reply-To: <45550@nixpkgs.nixlore.dev>
References: <45550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45550#issuecomment-415668985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45550&attempt_id=284b18fb-4479-49a9-a535-6c5333d1fda0)

The following builds were skipped because they don't evaluate on x86_64-darwin: openvdb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
