From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Mon, 04 Mar 2019 20:09:50 +0000
Message-ID: <56565.rc262223163@nixpkgs.nixlore.dev>
In-Reply-To: <56565.patch.9f7f367bf5c1@nixpkgs.nixlore.dev>
References: <56565@nixpkgs.nixlore.dev> <56565.patch.9f7f367bf5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565#discussion_r262223163
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
> @@ -1,84 +1,102 @@
> [...]
> +  runScript = writeScript "plex-run-script" ''
> +    #!${stdenv.shell}
>  
> -  src = fetchurl {
> -    url = "https://downloads.plex.tv/plex-media-server/${version}-${vsnHash}/plexmediaserver-${version}-${vsnHash}.x86_64.rpm";
> -    inherit sha256;
> -  };
> +    set -eux

You can probably drop the `set -x` here
