From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package build input executables not in PATH in development mode shell
Date: Wed, 10 Apr 2019 09:55:29 +0000
Message-ID: <59257.c481624267@nixpkgs.nixlore.dev>
In-Reply-To: <59257@nixpkgs.nixlore.dev>
References: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-481624267
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downgraded my NixOS and now it works.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.33, NixOS, 19.09pre174426.acbdaa569f4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/store/6s8pxfslfgjw2ncgnqd6zclrz3wyzh2x-1233c8d9e9bc463899ed6a8cf0232e6bf36475ee.tar.gz`
```

So I suppose there is some recent change that broke this?

EDIT: Probably that version information is a bit misleading as I downgraded my system by setting the following in `configuration.nix`:

```
  nix.nixPath = [
    "nixpkgs=https://github.com/NixOS/nixpkgs/archive/1233c8d9e9bc463899ed6a8cf0232e6bf36475ee.tar.gz"
    "nixos-config=/etc/nixos/configuration.nix"
  ];
```

If there's a better way to pin system-wide nixpkgs, I'd be happy to hear. This method didn't provide sha256 validation.
