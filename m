From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] masterpdfeditor: use autoPatchelfHook
Date: Fri, 27 Apr 2018 07:44:17 +0000
Message-ID: <39592.c384892444@nixpkgs.nixlore.dev>
In-Reply-To: <39592@nixpkgs.nixlore.dev>
References: <39592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39592#issuecomment-384892444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39592&attempt_id=8d3ec20a-dc76-4e10-8437-92a5b6fabe8f)

The following builds were skipped because they don't evaluate on aarch64-linux: masterpdfeditor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
