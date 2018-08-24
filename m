From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.1 -> 4.4.2
Date: Fri, 24 Aug 2018 08:44:28 +0000
Message-ID: <45558.c415694601@nixpkgs.nixlore.dev>
In-Reply-To: <45558@nixpkgs.nixlore.dev>
References: <45558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45558#issuecomment-415694601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45558&attempt_id=759f5690-000f-455f-8260-8ecc176f6bbe)

The following builds were skipped because they don't evaluate on x86_64-darwin: nagios

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
