From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.0.1 -> 3.1.0
Date: Tue, 16 Oct 2018 08:38:12 +0000
Message-ID: <48314.c430151340@nixpkgs.nixlore.dev>
In-Reply-To: <48314@nixpkgs.nixlore.dev>
References: <48314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48314#issuecomment-430151340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48314&attempt_id=89c93f34-c208-41c3-8934-46c3ab69b807)

The following builds were skipped because they don't evaluate on aarch64-linux: sonic-pi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
