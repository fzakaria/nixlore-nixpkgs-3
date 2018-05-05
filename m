From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: renaming commands is not needed anymore
Date: Sat, 05 May 2018 05:08:21 +0000
Message-ID: <39983.c386779942@nixpkgs.nixlore.dev>
In-Reply-To: <39983@nixpkgs.nixlore.dev>
References: <39983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39983#issuecomment-386779942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39983&attempt_id=bbae3866-d71d-4f33-86ed-7b5707f80f2e)

The following builds were skipped because they don't evaluate on x86_64-darwin: way-cooler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
