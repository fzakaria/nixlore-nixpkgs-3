From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Mon, 13 Apr 2020 19:24:57 +0000
Message-ID: <84158.rc407668069@nixpkgs.nixlore.dev>
In-Reply-To: <84158.rc407623151@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.rc407623151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r407668069
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,61 +1,94 @@
> [...]
> +
> +  patches = [
> +    # https://build.opensuse.org/package/show/openSUSE%3AFactory/plymouth
> +    ./manpages.patch
> +    # ./only_use_fb_for_cirrus_bochs.patch
> +  ] ++ stdenv.lib.optionals withLabelFt [
> +    # https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/45
> +    ./v3-0001-ply-label-Don-t-crash-if-label-plugin-fails.patch

It isn't necessary but without it, some of the functionality for some themes will be impacted, anything that uses `display-message` won't be shown since we don't bundle the original `label.so` since it's far more bloated than `label-ft.so`.

But if it's just the password prompt (basically a pile of images) and the background, then no it isn't needed.
