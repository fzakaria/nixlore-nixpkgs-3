From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.0 -> 4.4.1
Date: Wed, 04 Jul 2018 04:55:39 +0000
Message-ID: <42980.c402362898@nixpkgs.nixlore.dev>
In-Reply-To: <42980@nixpkgs.nixlore.dev>
References: <42980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42980#issuecomment-402362898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42980&attempt_id=a2772212-ec2e-4e08-a39b-59de22dc0010)

The following builds were skipped because they don't evaluate on x86_64-darwin: nagios

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
