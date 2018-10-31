From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lc0: init at 0.18.0-rc1
Date: Wed, 31 Oct 2018 20:22:11 +0000
Message-ID: <47392.c434834181@nixpkgs.nixlore.dev>
In-Reply-To: <47392@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392#issuecomment-434834181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47392&attempt_id=4455a530-06d2-41bb-a10c-664e76febed5)

The following builds were skipped because they don't evaluate on x86_64-linux: lc0

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
