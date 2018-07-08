From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: fix application shortcut
Date: Sun, 08 Jul 2018 16:36:22 +0000
Message-ID: <43225.c403299797@nixpkgs.nixlore.dev>
In-Reply-To: <43225@nixpkgs.nixlore.dev>
References: <43225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43225#issuecomment-403299797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43225&attempt_id=09a518d0-bf2a-4016-8e7c-c3ab98f85817)

The following builds were skipped because they don't evaluate on x86_64-linux: anydesk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
