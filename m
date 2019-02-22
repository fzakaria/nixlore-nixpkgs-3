From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Fri, 22 Feb 2019 18:07:46 +0000
Message-ID: <55741.rc259452941@nixpkgs.nixlore.dev>
In-Reply-To: <55741.rc259450417@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.rc259450417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r259452941
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "LedgerHQ";
> +    repo = "udev-rules";
> +    rev = "20cc1651eb551c4855aaa56628c77eaeb3031c22";
> +    sha256 = "0riydkc4in10pv4qlrvbg3w78qsvxly5caa3zwyqcmsm5fmprqky";
> +  };
> +
> +  configurePhase = false;
> +  buildPhase = false;

Yeah it actually doesn't have an effect https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387451287 :laughing: 

nulling the configure phase is fine too. But we should probably fix that.
