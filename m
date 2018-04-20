From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.5 -> 3.6
Date: Fri, 20 Apr 2018 13:14:23 +0000
Message-ID: <39242.c383091895@nixpkgs.nixlore.dev>
In-Reply-To: <39242@nixpkgs.nixlore.dev>
References: <39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39242#issuecomment-383091895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39242&attempt_id=be40cfba-48fc-4cc4-9f18-1ff98ccc91ab)

The following builds were skipped because they don't evaluate on x86_64-darwin: fio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
