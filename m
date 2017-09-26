From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stupidterm: init at 20170315-752316a
Date: Tue, 26 Sep 2017 06:45:02 +0000
Message-ID: <29779.rc140968805@nixpkgs.nixlore.dev>
In-Reply-To: <29779.patch.ce954c56dde8@nixpkgs.nixlore.dev>
References: <29779@nixpkgs.nixlore.dev> <29779.patch.ce954c56dde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29779#discussion_r140968805
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stupidterm/default.nix b/pkgs/applications/misc/stupidterm/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    substituteAll ${./stupidterm.desktop} $out/share/applications/stupidterm.desktop
> +    substituteAll stupidterm.ini $out/share/stupidterm/stupidterm.ini
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple wrapper around the VTE terminal emulator widget for GTK+";
> +    longDescription = ''
> +      Simple wrapper around the VTE terminal emulator widget for GTK+

I usually see that `longDescription` ends with a period (i.e. has full sentences and stuff). Don't think there is any recommendation though.
