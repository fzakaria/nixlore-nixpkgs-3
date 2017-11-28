From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 28 Nov 2017 04:00:22 +0000
Message-ID: <24986.rc153390549@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r153390549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/glib-2.0/schemas/ $out/lib/girepository-1.0
> +    cp onboard-default-settings.gschema.override.example $out/share/glib-2.0/schemas/10_onboard-default-settings.gschema.override
> +
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/
> +
> +    addToSearchPath GI_TYPELIB_PATH $out/lib/girepository-1.0
> +    addToSearchPath XDG_DATA_DIRS $out/share

Similarly here, `addToSearch` adds to path of packages that use this dependency. And I think it would only work as a part of setup hook anyway.
