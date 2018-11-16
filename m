From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Fri, 16 Nov 2018 10:56:18 +0000
Message-ID: <42075.rc234165385@nixpkgs.nixlore.dev>
In-Reply-To: <42075.patch.bdfde8cb55fc@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev> <42075.patch.bdfde8cb55fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#discussion_r234165385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    fullPath = stdenv.lib.makeLibraryPath deps;
> +    preConfigure = "export HOME=$PWD";
> +
> +    makeWrapperArgs = [
> +      "--prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib"
> +      "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
> +      "--prefix XDG_DATA_DIRS : $out/share"
> +      "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"

GSETTINGS_SCHEMAS_PATH will be also set automatically by `wrapGAppsHook` when `glib gnome3.gsettings_desktop_schemas` are in `buildInputs`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/rambox/default.nix#L33
