From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinotify-kqueue: init at 20180201
Date: Fri, 10 Aug 2018 09:43:26 +0000
Message-ID: <44852.c412033654@nixpkgs.nixlore.dev>
In-Reply-To: <44852@nixpkgs.nixlore.dev>
References: <44852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44852#issuecomment-412033654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44852&attempt_id=e1c650e0-f4f9-4091-8d5b-768841149341)

The following builds were skipped because they don't evaluate on aarch64-linux: libinotify-kqueue

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
