From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpad: init at 5.0.0
Date: Sun, 24 Sep 2017 01:00:10 +0000
Message-ID: <29720.rc140644736@nixpkgs.nixlore.dev>
In-Reply-To: <29720.patch.9702d2e57c84@nixpkgs.nixlore.dev>
References: <29720@nixpkgs.nixlore.dev> <29720.patch.9702d2e57c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29720#discussion_r140644736
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpad/default.nix b/pkgs/applications/misc/xpad/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ glib intltool gtk3 gtksourceview ];
> +
> +  autoreconfPhase = ''
> +    ./autogen.sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Xpad is a sticky note application for jotting down things to remember.";

The description should not start with the package name and should not have a period at the end. No big deal obviously but this is mentioned in CONTRIBUTING.md btw, which you checked off.
