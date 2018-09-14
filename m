From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: 1.4.5 -> 1.5.1
Date: Fri, 14 Sep 2018 06:51:26 +0000
Message-ID: <46590.c421249405@nixpkgs.nixlore.dev>
In-Reply-To: <46590@nixpkgs.nixlore.dev>
References: <46590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46590#issuecomment-421249405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46590&attempt_id=868a2388-5bb6-4f78-a83f-8b646f13c070)

The following builds were skipped because they don't evaluate on x86_64-darwin: glava

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
