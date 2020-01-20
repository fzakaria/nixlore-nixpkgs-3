From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Mon, 20 Jan 2020 19:19:34 +0000
Message-ID: <78051.rc368695750@nixpkgs.nixlore.dev>
In-Reply-To: <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368695750
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  configureFlags = lib.optional (!speechSupport) "--disable-speech";
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    wrapGAppsHook
> +    pkgconfig
> +    # doc generation
> +    gnome-doc-utils

there's this awesome pr that migrates to using `yelp-tools` https://github.com/dasher-project/dasher/pull/169 (gnome-doc-utils is deprecated).
Not sure if that branch is up-to-date, but fedora has it as a downstream patch https://src.fedoraproject.org/rpms/dasher/blob/master/f/gnome-doc-utils-depr.patch. I think we should use this.
