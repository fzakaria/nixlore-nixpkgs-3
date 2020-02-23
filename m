From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Sun, 23 Feb 2020 16:48:13 +0000
Message-ID: <65426.rc383020111@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r383020111
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkgconfig intltool ];
> +  autoreconfPhase = "${stdenv.shell} ./autogen.sh";
> +  buildInputs = [ pidgin glib libnotify purple-events ];
> +
> +  configureFlags = [ "--with-purple-plugindir=${placeholder "out"}/lib/purple-2" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://purple-libnotify-plus.sardemff7.net/;

Same here: Although upstream uses this URL as it's website as in the GitHub repo description, it redirects to the GitHub page, implying perhaps we should use the following:

```suggestion
    homepage = "https://github.com/sardemff7/purple-libnotify-plus";
```

Note the quotes added.
