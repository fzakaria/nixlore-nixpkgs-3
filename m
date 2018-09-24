From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add aliases sub-option for virtual hosts
Date: Mon, 24 Sep 2018 09:10:17 +0000
Message-ID: <47224.c423915174@nixpkgs.nixlore.dev>
In-Reply-To: <47224@nixpkgs.nixlore.dev>
References: <47224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47224#issuecomment-423915174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47224&attempt_id=c0aaf298-bcf7-4ee5-b87d-230c1552df0e)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.tomcat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
