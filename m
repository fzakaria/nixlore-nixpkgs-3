From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.6.1 -> 1.7.0
Date: Fri, 20 Apr 2018 09:10:16 +0000
Message-ID: <39210.c383035874@nixpkgs.nixlore.dev>
In-Reply-To: <39210@nixpkgs.nixlore.dev>
References: <39210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39210#issuecomment-383035874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39210&attempt_id=4d849e64-aa87-4ee8-964c-d78f28eb6412)

The following builds were skipped because they don't evaluate on x86_64-darwin: opendht

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
