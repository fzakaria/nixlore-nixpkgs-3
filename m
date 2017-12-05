From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 05 Dec 2017 21:41:00 +0000
Message-ID: <24986.rc155084072@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r155084072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/
> +  '';
> +
> +  meta = {
> +    homepage = https://launchpad.net/onboard;
> +    description = "An onscreen keyboard useful for tablet PC users and for mobility impaired users.";
> +    longDescription = ''

I would get rid of the long description. dconf is now added automatically thanks to `propagatedUserEnvPkgs`, changing advanced configuration is not NixOS specific, the a11y bus is not specific to this package… The only thing that matters is hunspell and we are do not even know how to use it.
