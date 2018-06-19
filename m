From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 4.0 -> 4.0.2
Date: Tue, 19 Jun 2018 06:05:20 +0000
Message-ID: <42206.c398284478@nixpkgs.nixlore.dev>
In-Reply-To: <42206@nixpkgs.nixlore.dev>
References: <42206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42206#issuecomment-398284478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42206&attempt_id=8db929c7-e6a9-4e99-a7f4-5338779b346d)

The following builds were skipped because they don't evaluate on x86_64-darwin: swiften

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
