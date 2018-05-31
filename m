From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton-git: 2016-08-10 -> 2018-05-21
Date: Thu, 31 May 2018 17:20:16 +0000
Message-ID: <41317.c393607822@nixpkgs.nixlore.dev>
In-Reply-To: <41317@nixpkgs.nixlore.dev>
References: <41317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41317#issuecomment-393607822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41317&attempt_id=71c4c58b-d642-4d51-9dee-6baa35bcf395)

The following builds were skipped because they don't evaluate on x86_64-darwin: compton-git

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
