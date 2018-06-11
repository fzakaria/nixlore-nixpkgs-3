From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat service: fix webapps default option
Date: Mon, 11 Jun 2018 00:12:15 +0000
Message-ID: <40657.c396093230@nixpkgs.nixlore.dev>
In-Reply-To: <40657@nixpkgs.nixlore.dev>
References: <40657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40657#issuecomment-396093230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40657&attempt_id=50a0d463-3cb5-4ae7-bf34-189a427e0c1d)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.tomcat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
