From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szip: fix url (previous ftp is now private)
Date: Tue, 23 Oct 2018 14:44:38 +0000
Message-ID: <48467.c432276798@nixpkgs.nixlore.dev>
In-Reply-To: <48467@nixpkgs.nixlore.dev>
References: <48467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48467#issuecomment-432276798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48467&attempt_id=b54a6ace-3560-464d-98f7-e191cbb616da)

The following builds were skipped because they don't evaluate on aarch64-linux: szip

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
