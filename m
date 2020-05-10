From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 12:18:20 +0000
Message-ID: <87484.rc422637407@nixpkgs.nixlore.dev>
In-Reply-To: <87484.rc422631806@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev> <87484.rc422631806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484#discussion_r422637407
X-GitHub-Login: martinetd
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

Sure, can do. Note that if you have anything linked to glibc you pull in pkgs.glibcLocales already by default so this really isn't adding anything to the chroot (just you now have two versions instead of one); but I can understand not having locales at all.

FWIW all my confinements are binSh = null and mode = "chroot-only" and I now have quite a few :/ Some services like postgres need /proc/self/fd or /dev/null but I'd rather just mount the required directory rather than the whole thing. `fullUnit` is that same that kind of makes confinement a bit moot if you expose all of this, ProtectSystem is the just about the same... (btw see #87420 about ProtectSystem, forgot to cc you)

Anyway, updating with default package set.
