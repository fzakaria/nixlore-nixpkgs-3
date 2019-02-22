From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Fri, 22 Feb 2019 18:05:55 +0000
Message-ID: <55741.rc259452406@nixpkgs.nixlore.dev>
In-Reply-To: <55741.rc259450417@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.rc259450417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r259452406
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

> @worldofpeace do you know if this is the right way to disable configuring and building? I see other expressions using `dontBuild` and `dontConfigure`.

I actually suggested to do that above https://github.com/NixOS/nixpkgs/pull/55741#discussion_r257482429 https://github.com/NixOS/nixpkgs/pull/55741#discussion_r257482424


> `dontBuild` is in the manual, but `dontConfigure` isn't.

Hmm thought it was https://github.com/NixOS/nixpkgs/issues/39958
