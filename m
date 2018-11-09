From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: init at 2.3.12
Date: Fri, 09 Nov 2018 21:10:06 +0000
Message-ID: <50069.c437496088@nixpkgs.nixlore.dev>
In-Reply-To: <50069@nixpkgs.nixlore.dev>
References: <50069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50069#issuecomment-437496088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50069&attempt_id=f36e4f9c-d2a0-4e03-a56b-63907b5efadd)

The following builds were skipped because they don't evaluate on aarch64-linux: standardnotes

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
