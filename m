From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento4: init at 1.5.1-624
Date: Mon, 01 Oct 2018 22:56:34 +0000
Message-ID: <47632.c426091252@nixpkgs.nixlore.dev>
In-Reply-To: <47632@nixpkgs.nixlore.dev>
References: <47632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47632#issuecomment-426091252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47632&attempt_id=b8ade848-4eb7-4b16-968e-fae1aba586c9)

The following builds were skipped because they don't evaluate on x86_64-darwin: bento4

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
