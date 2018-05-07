From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 1.0.1-RC-Preview -> 1.0.2
Date: Mon, 07 May 2018 09:46:02 +0000
Message-ID: <40079.c387014968@nixpkgs.nixlore.dev>
In-Reply-To: <40079@nixpkgs.nixlore.dev>
References: <40079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40079#issuecomment-387014968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40079&attempt_id=d568ed0b-2180-4a1d-bffb-203bd827e72b)

The following builds were skipped because they don't evaluate on x86_64-darwin: blobfuse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
