From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.3 -> 2.2.4
Date: Thu, 30 Aug 2018 16:15:16 +0000
Message-ID: <45793.c417377392@nixpkgs.nixlore.dev>
In-Reply-To: <45793@nixpkgs.nixlore.dev>
References: <45793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45793#issuecomment-417377392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45793&attempt_id=178fc57a-6fb3-4b3f-9cad-e42e4aacd0f1)

The following builds were skipped because they don't evaluate on x86_64-darwin: urh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
