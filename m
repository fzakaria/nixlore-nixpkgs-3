From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 11:33:23 +0000
Message-ID: <87484.rc422631806@nixpkgs.nixlore.dev>
In-Reply-To: <87484.patch.231a8f581aaa@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev> <87484.patch.231a8f581aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484#discussion_r422631806
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -194,6 +195,9 @@ in {
>            echo "BindReadOnlyPaths=$storePath"
>          fi
>        done < "$closureInfo/store-paths" >> "$serviceFile"
> +
> +      # add i18n locale as well ($LOCAL_ARCHIVE)
> +      echo "BindReadOnlyPaths=$i18nGlibcLocales" >> "$serviceFile"

This makes it very hard to exclude `glibcLocales` from the chroot and at least for my deployment I specifically want to avoid adding anything that is not *explicitly* needed, which includes locales.

Instead I'd rather provide a default definition for `systemd.services.*.confinement.packages` instead of adding it here unconditionally. If one would like to get rid of locales, it's just a matter of using `mkForce` or `mkOverride` on that option.
