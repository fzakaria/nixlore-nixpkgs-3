From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-tools: 2.10.3 -> 2.10.4
Date: Wed, 06 Jun 2018 07:36:44 +0000
Message-ID: <41539.c394970997@nixpkgs.nixlore.dev>
In-Reply-To: <41539@nixpkgs.nixlore.dev>
References: <41539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41539#issuecomment-394970997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41539&attempt_id=c7f12eaf-81f2-45ba-9a2e-392504fe6ae0)

The following builds were skipped because they don't evaluate on x86_64-darwin: lttng-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
