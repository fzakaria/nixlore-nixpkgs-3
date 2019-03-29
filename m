From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weston: 5.0.0 -> 6.0.0
Date: Fri, 29 Mar 2019 23:59:02 +0000
Message-ID: <58522.rc270602662@nixpkgs.nixlore.dev>
In-Reply-To: <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev> <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522#discussion_r270602662
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,42 +1,47 @@
> [...]
> -    "--enable-screen-sharing"
> -    "--enable-clients"
> -    "--enable-weston-launch"
> -    "--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
> -  ] ++ stdenv.lib.optional (freerdp != null) "--enable-rdp-compositor"
> -    ++ stdenv.lib.optional (vaapi != null) "--enable-vaapi-recorder"
> +  mesonFlags= [
> +    "-Dbackend-x11=true"

Should we specify all options even if wee keep the default? (I don't have a strong opinion here, just to clarify - it's a bit more explicit but makes it less obvious where we deviate from the upstream defaults)

Edit: IMO it would actually be cleaner if we'd just specify the options that we want to change/override, but I'm fine with keeping them if you disagree.
