From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Wed, 22 Jan 2020 13:58:16 +0000
Message-ID: <77826.rc369573179@nixpkgs.nixlore.dev>
In-Reply-To: <77826.patch.c4d75cbb0c4c@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev> <77826.patch.c4d75cbb0c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#discussion_r369573179
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -387,7 +388,32 @@ let
> [...]
> +    open_with_hardware() {
> +      local passsphrase
> +
> +        ${if fido2.passwordLess then ''
> +          export passphrase=""
> +        '' else ''
> +          echo -n "FIDO2 salt for ${device}: "
> +          read -rs passphrase

`read` can do prompt too. We can replace these two lines with a single one:

`read -rsp "FIDO2 salt for ${device}: " passphrase`
