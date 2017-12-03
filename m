From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sun, 03 Dec 2017 03:11:21 +0000
Message-ID: <24986.rc154512918@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc153390005@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc153390005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r154512918
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/glib-2.0/schemas/ $out/lib/girepository-1.0
> +    cp onboard-default-settings.gschema.override.example $out/share/glib-2.0/schemas/10_onboard-default-settings.gschema.override
> +
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/
> +
> +    addToSearchPath GI_TYPELIB_PATH $out/lib/girepository-1.0

Removing ```glib-compile-schemas``` results in the program erroring out with the following

> ERROR Config: gsettings schema for 'org.onboard.keyboard' not installed

Do you have any suggestions regarding this?
