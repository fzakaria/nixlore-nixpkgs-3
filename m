From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Wed, 06 Dec 2017 01:08:09 +0000
Message-ID: <24986.rc155123009@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r155123009
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +    substituteInPlace  ./setup.py \
> +      --replace '"killall",' '"${procps}/bin/pkill", "-x",'
> +  '';
> +
> +  postInstall = ''
> +    cp onboard-default-settings.gschema.override.example $out/share/glib-2.0/schemas/10_onboard-default-settings.gschema.override
> +
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/

No need for absolute path to `glib-compile-schemas` since it is already on path, thanks to being in build inputs.
