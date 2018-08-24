From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexi: Fixes build with QT5.11
Date: Fri, 24 Aug 2018 16:26:09 +0000
Message-ID: <45589.c415810864@nixpkgs.nixlore.dev>
In-Reply-To: <45589@nixpkgs.nixlore.dev>
References: <45589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45589#issuecomment-415810864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45589&attempt_id=f2f339a1-5e78-44fa-82bb-99a950d0ff56)

The following builds were skipped because they don't evaluate on x86_64-darwin: kexi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
