From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-multi-writer: init at 3.32.1
Date: Wed, 11 Sep 2019 14:57:01 +0000
Message-ID: <68446.rc323291034@nixpkgs.nixlore.dev>
In-Reply-To: <68446.rc323160309@nixpkgs.nixlore.dev>
References: <68446@nixpkgs.nixlore.dev> <68446.rc323160309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68446#discussion_r323291034
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-multi-writer/default.nix b/pkgs/applications/misc/gnome-multi-writer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = "3.32.1";
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1apdd8yi12zagf82k376a9wmdm27wzwdxpm2wf2pnwkaf786rmdw";
> +  };
> +
> +  nativeBuildInputs = [

> But still, since gtk-update-icon-cache is part of GTK, should not the clean up script be there as well

I'd agree
> Do you think it would make sense to actually move the setup hook to gtk?

You need the tool from gtk to generate it even for qt so it's probably best for it to be there.
