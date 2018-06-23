From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: 3.9.73 -> 3.10.10
Date: Sat, 23 Jun 2018 11:29:09 +0000
Message-ID: <42418.c399668521@nixpkgs.nixlore.dev>
In-Reply-To: <42418@nixpkgs.nixlore.dev>
References: <42418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42418#issuecomment-399668521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42418&attempt_id=9b519fdf-1fd2-4fa7-860e-9b0beb92dc82)

The following builds were skipped because they don't evaluate on x86_64-darwin: xcircuit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
