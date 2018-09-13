From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: init at 2.0.2
Date: Thu, 13 Sep 2018 19:12:38 +0000
Message-ID: <46610.c421119528@nixpkgs.nixlore.dev>
In-Reply-To: <46610@nixpkgs.nixlore.dev>
References: <46610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46610#issuecomment-421119528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46610&attempt_id=e5b160cd-9252-412a-9248-8f6b9732fdfd)

The following builds were skipped because they don't evaluate on x86_64-darwin: scalapack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
