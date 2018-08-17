From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fldigi: 4.0.17 -> 4.0.18
Date: Fri, 17 Aug 2018 10:50:06 +0000
Message-ID: <45236.c413829216@nixpkgs.nixlore.dev>
In-Reply-To: <45236@nixpkgs.nixlore.dev>
References: <45236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45236#issuecomment-413829216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45236&attempt_id=49b70eb9-81cd-4563-bbdd-629ec7b397e7)

The following builds were skipped because they don't evaluate on x86_64-darwin: fldigi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
