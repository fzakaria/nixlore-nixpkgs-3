From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update shadowsocks-libuv and add shadowsocks service
Date: Fri, 13 Apr 2018 10:52:07 +0000
Message-ID: <38896.c381099602@nixpkgs.nixlore.dev>
In-Reply-To: <38896@nixpkgs.nixlore.dev>
References: <38896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38896#issuecomment-381099602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38896&attempt_id=a64ff385-2604-4bd1-9232-5d5799557898)

The following builds were skipped because they don't evaluate on x86_64-darwin: shadowsocks-libev

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
