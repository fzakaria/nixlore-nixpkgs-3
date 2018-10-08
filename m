From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/triggerhappy: add module for triggerhappy hotkey daemon
Date: Mon, 08 Oct 2018 19:42:00 +0000
Message-ID: <45109.c427955774@nixpkgs.nixlore.dev>
In-Reply-To: <45109@nixpkgs.nixlore.dev>
References: <45109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45109#issuecomment-427955774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45109&attempt_id=308c3fc8-6162-4a52-adb7-e39fe64b5431)

The following builds were skipped because they don't evaluate on x86_64-darwin: triggerhappy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
