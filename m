From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Literate: 2017-05-28 -> 2018-08-20
Date: Tue, 21 Aug 2018 06:24:23 +0000
Message-ID: <45418.c414563321@nixpkgs.nixlore.dev>
In-Reply-To: <45418@nixpkgs.nixlore.dev>
References: <45418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45418#issuecomment-414563321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45418&attempt_id=700bc701-ac7c-4fca-a8a3-ef15c985faf5)

The following builds were skipped because they don't evaluate on aarch64-linux: Literate

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
