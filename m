From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Mon, 13 Apr 2020 18:02:33 +0000
Message-ID: <84158.rc407623151@nixpkgs.nixlore.dev>
In-Reply-To: <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r407623151
X-GitHub-Login: jtojnar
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

Is this patch set necessary for flicker-free experience? I would rather not include unmerged patches using legacy libraries (freetype).
