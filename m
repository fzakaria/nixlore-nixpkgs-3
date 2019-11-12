From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Tue, 12 Nov 2019 18:07:42 +0000
Message-ID: <69153.rc345361538@nixpkgs.nixlore.dev>
In-Reply-To: <69153.rc344383411@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev> <69153.rc344383411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#discussion_r345361538
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledger_agent/default.nix b/pkgs/development/python-modules/ledger_agent/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ledgerblue libagent setuptools wheel
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Using Ledger as hardware-based SSH/PGP agent";
> +    homepage = https://github.com/romanz/trezor-agent;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ hkjn np mmahut ];

Right, I asked @mmahut earlier in [this thread](https://github.com/NixOS/nixpkgs/pull/69153#issuecomment-533889159). I have not gotten an explicit approval from @np that he's fine being listed as a maintainer for all three packages, though figured that since we're splitting an existing package it'd be fine to keep the existing maintainers for the new packages.
