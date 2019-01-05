From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sat, 05 Jan 2019 11:52:06 +0000
Message-ID: <53261.rc245475693@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc245119948@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc245119948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245475693
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +     keyring lxml mock nose ofxclient ofxhome ofxparse pbr pycparser secretstorage six ];
> +
> +  doCheck = false; # Checks require ledger as a python package
> +
> +  meta = {
> +    homepage = https://github.com/egh/ledger-autosync;
> +    description = "OFX/CSV autosync for ledger and hledger";
> +    license = stdenv.lib.licenses.gpl3;

It's inconsistent. The `LICENSE` file is GPLv3 https://github.com/egh/ledger-autosync/blob/d1b3e069c26fe769971740adc8193bc42ff36c2c/LICENSE
and the `license` field in setup.py is GPLv3, https://github.com/egh/ledger-autosync/blob/master/setup.py#L21
but the classifier field does say LGPLv3 as you noted.

My own opinion is that its safest to mark it as whats in the `LICENSE` file, and anyway that's the more restrictive license.
