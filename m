From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bless: init at 0.6.2
Date: Sun, 02 Feb 2020 08:11:18 +0000
Message-ID: <75670.rc373827479@nixpkgs.nixlore.dev>
In-Reply-To: <75670.rc373764189@nixpkgs.nixlore.dev>
References: <75670@nixpkgs.nixlore.dev> <75670.rc373764189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75670#discussion_r373827479
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bless/default.nix b/pkgs/applications/editors/bless/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/afrantzis/bless";
> +    description = "Gtk# Hex Editor";
> +    maintainers = [ maintainers.mkg20001 ];
> +    license = licenses.gpl2;
> +    badPlatforms = [ "aarch64-linux" ];

Turns out the `gtk-sharp` dependency is not supported on darwin, so that's resolved ;).
