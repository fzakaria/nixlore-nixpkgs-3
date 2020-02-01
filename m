From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bless: init at 0.6.2
Date: Sat, 01 Feb 2020 07:26:03 +0000
Message-ID: <75670.rc373764109@nixpkgs.nixlore.dev>
In-Reply-To: <75670.patch.72337bec2269@nixpkgs.nixlore.dev>
References: <75670@nixpkgs.nixlore.dev> <75670.patch.72337bec2269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75670#discussion_r373764109
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bless/default.nix b/pkgs/applications/editors/bless/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    '';
> +
> +  preFixup = ''
> +    MPATH="${gtk-sharp-2_0}/lib/mono/gtk-sharp-2.0:${glib.out}/lib:${gtk2-x11}/lib:${gnome2.libglade}/lib:${gtk-sharp-2_0}/lib"
> +    wrapProgram $out/bin/bless --prefix MONO_PATH : "$MPATH" --prefix LD_LIBRARY_PATH : "$MPATH"
> +    '';
> +
> +  nativeBuildInputs = [

Maybe you could move this up, immediately after `buildInputs`, it's nicer to see build input together.
