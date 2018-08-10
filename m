From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Fri, 10 Aug 2018 22:40:52 +0000
Message-ID: <29441.rc209400098@nixpkgs.nixlore.dev>
In-Reply-To: <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev> <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#discussion_r209400098
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -5,62 +5,171 @@ with lib;
> [...]
> +                    echo -n "${device}" > /crypt-ramfs/device
> +
> +                    # and try reading it from /dev/console with a timeout
> +                    IFS= read -t 1 -r passphrase
> +                    if [ -n "$passphrase" ]; then
> +                       ${if luks.reusePassphrases then ''
> +                         # remember it for the next device
> +                         echo -n "$passphrase" > /crypt-ramfs/passphrase

@oxij: Keep in mind that this might leave artifacts of the passphrase in memory. In `cryptsetup`, the memory for the passphrase is explicitly zeroed - here it is not - plus I wouldn't trust the shell to actually zero the memory even if you unset or overwrite the `passphrase` variable.
