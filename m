From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.0 -> 2018.1
Date: Thu, 26 Apr 2018 15:12:44 +0000
Message-ID: <39560.c384677569@nixpkgs.nixlore.dev>
In-Reply-To: <39560@nixpkgs.nixlore.dev>
References: <39560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39560#issuecomment-384677569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39560&attempt_id=da85fbe1-53ad-402e-a8e4-cfdf3a421e35)

The following builds were skipped because they don't evaluate on x86_64-darwin: batctl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
