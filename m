From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: fixing the executable name
Date: Mon, 13 Apr 2020 16:20:30 +0000
Message-ID: <85150.rc407566627@nixpkgs.nixlore.dev>
In-Reply-To: <85150.patch.edd5c2433bf8@nixpkgs.nixlore.dev>
References: <85150@nixpkgs.nixlore.dev> <85150.patch.edd5c2433bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85150#discussion_r407566627
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookworm/default.nix b/pkgs/applications/office/bookworm/default.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      chmod +x meson/post_install.py
>      patchShebangs meson/post_install.py
> +
> +    # this changes the executable name
> +    # from 'com.github.babluboy.bookworm' to 'bookworm'
> +    sed -i "s/    meson.project_name(),/    'bookworm',/g" meson.build;

I would rather make a symlink after installation. Other packages might depend on this executable to be available.
