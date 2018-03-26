From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: -Wno-error
Date: Mon, 26 Mar 2018 20:38:11 +0000
Message-ID: <37891.c376303648@nixpkgs.nixlore.dev>
In-Reply-To: <37891@nixpkgs.nixlore.dev>
References: <37891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37891#issuecomment-376303648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37891&attempt_id=dea6dc71-a83c-45b7-9d55-e0781d50ccc7)

The following builds were skipped because they don't evaluate on x86_64-darwin: usbredir

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
