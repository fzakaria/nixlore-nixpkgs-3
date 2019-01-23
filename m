From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.luit: fix darwin build
Date: Wed, 23 Jan 2019 05:39:37 +0000
Message-ID: <54481.rc250061208@nixpkgs.nixlore.dev>
In-Reply-To: <54481.patch.8c0cc98600b1@nixpkgs.nixlore.dev>
References: <54481@nixpkgs.nixlore.dev> <54481.patch.8c0cc98600b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54481#discussion_r250061208
X-GitHub-Login: Mic92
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

Is libiconv null on other platforms?
