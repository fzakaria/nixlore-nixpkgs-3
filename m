From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Sun, 17 Feb 2019 00:05:23 +0000
Message-ID: <55741.rc257482424@nixpkgs.nixlore.dev>
In-Reply-To: <55741.patch.1bc0d79650bd@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.patch.1bc0d79650bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r257482424
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ledger.nix b/nixos/modules/hardware/ledger.nix
> @@ -0,0 +1,46 @@
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "LedgerHQ";
> +      repo = "udev-rules";
> +      rev = "20cc1651eb551c4855aaa56628c77eaeb3031c22";
> +      sha256 = "0riydkc4in10pv4qlrvbg3w78qsvxly5caa3zwyqcmsm5fmprqky";
> +    };
> +
> +    configurePhase = false;

```suggestion
    dontConfigure = true;
```
