From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] masterpdfeditor: use autoPatchelfHook
Date: Fri, 27 Apr 2018 07:44:19 +0000
Message-ID: <39592.c384892452@nixpkgs.nixlore.dev>
In-Reply-To: <39592@nixpkgs.nixlore.dev>
References: <39592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39592#issuecomment-384892452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39592&attempt_id=c4afe0cd-1e70-44a0-bbcb-106ddbc1bd58)

The following builds were skipped because they don't evaluate on x86_64-darwin: masterpdfeditor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
