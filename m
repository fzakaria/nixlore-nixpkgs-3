From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: add all needed execve runtime paths
Date: Mon, 12 Nov 2018 17:24:10 +0000
Message-ID: <50277.c437963077@nixpkgs.nixlore.dev>
In-Reply-To: <50277@nixpkgs.nixlore.dev>
References: <50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50277#issuecomment-437963077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50277&attempt_id=29fb0e57-72c4-4f72-aab1-f9023994247b)

The following builds were skipped because they don't evaluate on x86_64-darwin: cups-filters

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
