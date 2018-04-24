From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.5.3 -> 1.6.1
Date: Tue, 24 Apr 2018 10:01:29 +0000
Message-ID: <39401.c383875945@nixpkgs.nixlore.dev>
In-Reply-To: <39401@nixpkgs.nixlore.dev>
References: <39401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39401#issuecomment-383875945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39401&attempt_id=d6319e7a-4e37-4a97-ad45-48e824c662ba)

The following builds were skipped because they don't evaluate on x86_64-darwin: telegraf

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
