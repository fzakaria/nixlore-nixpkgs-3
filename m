From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 5.18 -> 6.2
Date: Tue, 16 Oct 2018 05:30:30 +0000
Message-ID: <48513.c430105997@nixpkgs.nixlore.dev>
In-Reply-To: <48513@nixpkgs.nixlore.dev>
References: <48513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48513#issuecomment-430105997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48513&attempt_id=90cf8654-909c-48d5-86ce-74237622fa0a)

The following builds were skipped because they don't evaluate on x86_64-darwin: gpxsee

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
