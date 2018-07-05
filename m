From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Asterisk xmpp support
Date: Thu, 05 Jul 2018 22:00:13 +0000
Message-ID: <43060.c402865447@nixpkgs.nixlore.dev>
In-Reply-To: <43060@nixpkgs.nixlore.dev>
References: <43060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43060#issuecomment-402865447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43060&attempt_id=ef35cf5f-4519-45bd-8093-9c3f589f639d)

The following builds were skipped because they don't evaluate on x86_64-darwin: asterisk-stable, asterisk-lts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
