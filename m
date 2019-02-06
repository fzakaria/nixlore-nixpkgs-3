From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Wed, 06 Feb 2019 20:35:32 +0000
Message-ID: <53717.rc254440630@nixpkgs.nixlore.dev>
In-Reply-To: <53717.rc253240014@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev> <53717.rc253240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#discussion_r254440630
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  propagatedBuildInputs = with python27Packages; [
> +    pygtk
> +    miniupnpc
> +    mutagen
> +    notify
> +  ] ++ lib.lists.optional enableGeoIP
> +     (GeoIP.overrideAttrs (_: {
> +       propagatedBuildInputs = lib.lists.singleton

Sorry, I did not explain enough. I meant something like `GeoIP.override { inherit geoip; }`.
