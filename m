From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Fri, 20 Nov 2020 09:36:00 +0000
Message-ID: <65426.rc527565541@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r527565541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ pidgin glib ];
> +
> +  configureFlags = [ "--with-purple-plugindir=${placeholder "out"}/lib/purple-2" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://purple-events.sardemff7.net/;
> +    description = "libpurple events handling plugin and library";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
