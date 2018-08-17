From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: get rid of launcher script, only use makeWrapper
Date: Fri, 17 Aug 2018 15:07:00 +0000
Message-ID: <45270.c413895578@nixpkgs.nixlore.dev>
In-Reply-To: <45270@nixpkgs.nixlore.dev>
References: <45270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45270#issuecomment-413895578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45270&attempt_id=61d68ffe-1580-4d51-a2f0-52812c78872f)

The following builds were skipped because they don't evaluate on aarch64-linux: jameica

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
