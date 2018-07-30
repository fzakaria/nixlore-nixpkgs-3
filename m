From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.3 -> 5.1.4 (18.03)
Date: Mon, 30 Jul 2018 14:36:35 +0000
Message-ID: <44232.c408885973@nixpkgs.nixlore.dev>
In-Reply-To: <44232@nixpkgs.nixlore.dev>
References: <44232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44232#issuecomment-408885973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44232&attempt_id=f5d956dd-9427-448f-86ad-92eb73f9cd50)

The following builds were skipped because they don't evaluate on x86_64-darwin: dbeaver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
