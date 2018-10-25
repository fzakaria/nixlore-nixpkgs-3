From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: ran update-runtime.py
Date: Thu, 25 Oct 2018 09:01:03 +0000
Message-ID: <49095.c432971767@nixpkgs.nixlore.dev>
In-Reply-To: <49095@nixpkgs.nixlore.dev>
References: <49095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49095#issuecomment-432971767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49095&attempt_id=80a6db1c-e368-4e69-8646-03b0cae86634)

The following builds were skipped because they don't evaluate on x86_64-linux: steam

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
