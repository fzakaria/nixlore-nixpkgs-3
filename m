From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 17.3.9 -> 18.0.3
Date: Wed, 09 May 2018 06:17:34 +0000
Message-ID: <40179.c387632091@nixpkgs.nixlore.dev>
In-Reply-To: <40179@nixpkgs.nixlore.dev>
References: <40179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40179#issuecomment-387632091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40179&attempt_id=8ded0991-dbe8-4ac6-9e92-6d9bfefde238)

The following builds were skipped because they don't evaluate on x86_64-darwin: mesa_noglu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
