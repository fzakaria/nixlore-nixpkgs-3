From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.5.1 -> 3.6.0
Date: Tue, 16 Oct 2018 04:50:25 +0000
Message-ID: <48510.c430099787@nixpkgs.nixlore.dev>
In-Reply-To: <48510@nixpkgs.nixlore.dev>
References: <48510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48510#issuecomment-430099787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48510&attempt_id=2ec5c4c5-d12c-4e5f-a264-73ecefb6d044)

The following builds were skipped because they don't evaluate on x86_64-darwin: gzdoom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
