From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.6.0 -> 52.7.4
Date: Mon, 30 Apr 2018 18:24:55 +0000
Message-ID: <39736.c385486006@nixpkgs.nixlore.dev>
In-Reply-To: <39736@nixpkgs.nixlore.dev>
References: <39736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39736#issuecomment-385486006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39736&attempt_id=7c65dc4c-ffaa-4094-a876-eec4aa44e1a0)

The following builds were skipped because they don't evaluate on x86_64-darwin: spidermonkey_52

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
