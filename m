From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.luit: fix darwin build
Date: Wed, 23 Jan 2019 08:40:43 +0000
Message-ID: <54481.rc250097186@nixpkgs.nixlore.dev>
In-Reply-To: <54481.rc250061208@nixpkgs.nixlore.dev>
References: <54481@nixpkgs.nixlore.dev> <54481.rc250061208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54481#discussion_r250097186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -143,10 +143,12 @@ self: super:
> [...]
> -  # See https://bugs.freedesktop.org/show_bug.cgi?id=47792
> -  # Once the bug is fixed upstream, this can be removed.
>    luit = super.luit.overrideAttrs (attrs: {
> +    # See https://bugs.freedesktop.org/show_bug.cgi?id=47792
> +    # Once the bug is fixed upstream, this can be removed.
>      configureFlags = [ "--disable-selective-werror" ];
> +
> +    buildInputs = attrs.buildInputs ++ [libiconv];

No.  Anyway, it's small &ndash; see `glibcIconv` definition in `all-packages.nix`
