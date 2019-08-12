From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Mon, 12 Aug 2019 21:05:47 +0000
Message-ID: <65291.rc313128189@nixpkgs.nixlore.dev>
In-Reply-To: <65291.rc308818042@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev> <65291.rc308818042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#discussion_r313128189
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-test-paths.patch b/pkgs/development/libraries/flatpak/fix-test-paths.patch
> @@ -105,21 +111,20 @@
> [...]
>  +chmod -R u+w ${DIR} # nix store has read-only directories which would cause problems during clean-up, files need to be writable for sed
>  +find ${DIR} -type f -print0 | xargs -0 sed -i 's~/nix/store/~/usr/store/~g' # replace hardcoded paths
>  +find ${DIR} -type l | xargs -I '{}' sh -c 'tg="$(readlink "$1")"; newtg="${tg#/nix/store/}"; if [ "$tg" != "$newtg" ]; then ln -fs "/usr/store/$newtg" "$1"; fi' -- '{}' # replace symlink targets
> -+
> -+# We copy the whole locale archive because we do not have C.UTF8 locale
> - mkdir -p ${DIR}/usr/lib/locale/
> --cp -r /usr/lib/locale/C.* ${DIR}/usr/lib/locale/en_US
> -+cp @glibcLocales@/lib/locale/locale-archive ${DIR}/usr/lib/locale/locale-archive

Most Flatpak tests seem to pass so perhaps `en_US` is not really needed.
