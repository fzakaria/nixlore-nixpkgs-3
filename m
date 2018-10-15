From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add setgid wrapper for postqueue/postdrop
Date: Mon, 15 Oct 2018 12:36:23 +0000
Message-ID: <48460.c429836400@nixpkgs.nixlore.dev>
In-Reply-To: <48460@nixpkgs.nixlore.dev>
References: <48460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48460#issuecomment-429836400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48460&attempt_id=63dcf836-af3a-46d4-ad4f-26a9e3ee6099)

The following builds were skipped because they don't evaluate on x86_64-darwin: postfix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
