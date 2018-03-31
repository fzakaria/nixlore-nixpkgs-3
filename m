From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.6.0 -> 1.6.1
Date: Sat, 31 Mar 2018 08:18:39 +0000
Message-ID: <38192.c377675988@nixpkgs.nixlore.dev>
In-Reply-To: <38192@nixpkgs.nixlore.dev>
References: <38192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38192#issuecomment-377675988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38192&attempt_id=daa8557c-eaea-4b62-8b99-b84e92435b59)

The following builds were skipped because they don't evaluate on x86_64-darwin: opendht

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
