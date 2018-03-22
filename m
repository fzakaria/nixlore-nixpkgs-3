From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.efl: 1.20.6 -> 1.20.7
Date: Thu, 22 Mar 2018 18:35:32 +0000
Message-ID: <37416.c375413915@nixpkgs.nixlore.dev>
In-Reply-To: <37416@nixpkgs.nixlore.dev>
References: <37416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37416#issuecomment-375413915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37416&attempt_id=ffdcce1c-91c5-465a-a13f-e19424a1bcee)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.efl, enlightenment.enlightenment, enlightenment.terminology

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
