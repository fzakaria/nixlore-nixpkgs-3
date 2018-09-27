From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stupidterm: 2018-03-10 -> 2018-09-25
Date: Thu, 27 Sep 2018 16:19:48 +0000
Message-ID: <47428.c425154842@nixpkgs.nixlore.dev>
In-Reply-To: <47428@nixpkgs.nixlore.dev>
References: <47428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47428#issuecomment-425154842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47428&attempt_id=88b20ca2-b9a0-487f-9158-90d30b69517a)

The following builds were skipped because they don't evaluate on x86_64-darwin: stupidterm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
