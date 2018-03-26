From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.17.0.2 -> 8.18.0.6
Date: Mon, 26 Mar 2018 11:45:22 +0000
Message-ID: <37858.c376137948@nixpkgs.nixlore.dev>
In-Reply-To: <37858@nixpkgs.nixlore.dev>
References: <37858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37858#issuecomment-376137948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37858&attempt_id=ff736073-e070-4fa0-9f7f-391278cc9f2e)

The following builds were skipped because they don't evaluate on aarch64-linux: skypeforlinux

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
