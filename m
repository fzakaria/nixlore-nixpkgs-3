From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: 8.161 -> 8.171
Date: Tue, 17 Apr 2018 20:23:59 +0000
Message-ID: <39086.c382129882@nixpkgs.nixlore.dev>
In-Reply-To: <39086@nixpkgs.nixlore.dev>
References: <39086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39086#issuecomment-382129882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39086&attempt_id=895ba289-5551-4857-9a0f-38069b2af1c2)

The following builds were skipped because they don't evaluate on x86_64-darwin: oraclejdk8

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
