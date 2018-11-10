From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.4 -> 4.6.5
Date: Sat, 10 Nov 2018 19:10:23 +0000
Message-ID: <50204.c437612307@nixpkgs.nixlore.dev>
In-Reply-To: <50204@nixpkgs.nixlore.dev>
References: <50204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50204#issuecomment-437612307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50204&attempt_id=229ca66c-eaf2-4b0b-b833-29f9e5b0b9b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: mod_wsgi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
