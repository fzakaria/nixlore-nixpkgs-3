From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iconpack-obsidian: restrict platforms to linux
Date: Mon, 07 May 2018 15:42:01 +0000
Message-ID: <40123.c387107185@nixpkgs.nixlore.dev>
In-Reply-To: <40123@nixpkgs.nixlore.dev>
References: <40123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40123#issuecomment-387107185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40123&attempt_id=b090f0b2-73f8-4661-bfc9-89c51af3da74)

The following builds were skipped because they don't evaluate on x86_64-darwin: iconpack-obsidian

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
