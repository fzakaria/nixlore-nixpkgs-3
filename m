From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: init at 5.6.0
Date: Thu, 13 Sep 2018 20:00:30 +0000
Message-ID: <46619.c421134022@nixpkgs.nixlore.dev>
In-Reply-To: <46619@nixpkgs.nixlore.dev>
References: <46619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46619#issuecomment-421134022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46619&attempt_id=24dca7ed-b06a-4d0b-8bad-8887d86ddd4c)

The following builds were skipped because they don't evaluate on x86_64-darwin: papi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
