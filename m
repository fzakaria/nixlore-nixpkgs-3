From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfxr: init at 1.2.1
Date: Mon, 13 May 2019 20:24:33 +0000
Message-ID: <61464.rc283520707@nixpkgs.nixlore.dev>
In-Reply-To: <61464.patch.5f253add0159@nixpkgs.nixlore.dev>
References: <61464@nixpkgs.nixlore.dev> <61464.patch.5f253add0159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61464#discussion_r283520707
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfxr/default.nix b/pkgs/applications/audio/sfxr/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, SDL
> +, gtk3
> +, gsettings-desktop-schemas
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "sfxr-${version}";

You can now use `pname = "sfxr";` and it'll create `name` itself.
