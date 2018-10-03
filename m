From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.09.16 -> 18.10.01
Date: Wed, 03 Oct 2018 10:26:58 +0000
Message-ID: <47729.c426586266@nixpkgs.nixlore.dev>
In-Reply-To: <47729@nixpkgs.nixlore.dev>
References: <47729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47729#issuecomment-426586266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47729&attempt_id=49adac79-6b69-4e1c-ba9c-13099dbee880)

The following builds were skipped because they don't evaluate on x86_64-darwin: shotcut

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
