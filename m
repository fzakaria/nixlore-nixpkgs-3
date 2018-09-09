From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: 0.12.4 -> 0.12.5, use Qt5
Date: Sun, 09 Sep 2018 13:55:45 +0000
Message-ID: <46392.c419717639@nixpkgs.nixlore.dev>
In-Reply-To: <46392@nixpkgs.nixlore.dev>
References: <46392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46392#issuecomment-419717639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46392&attempt_id=7ba0dbfa-72f5-4287-8f2a-20b2e09d56ed)

The following builds were skipped because they don't evaluate on x86_64-darwin: wkhtmltopdf

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
