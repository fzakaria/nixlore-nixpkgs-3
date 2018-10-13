From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 0.8.1 -> 0.9
Date: Sat, 13 Oct 2018 19:40:09 +0000
Message-ID: <48332.c429569579@nixpkgs.nixlore.dev>
In-Reply-To: <48332@nixpkgs.nixlore.dev>
References: <48332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48332#issuecomment-429569579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48332&attempt_id=65ad86d8-9860-49b9-83e6-c9fba93215e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: notmuch-bower

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
