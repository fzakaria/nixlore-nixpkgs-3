From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Tue, 20 Feb 2018 22:12:08 +0000
Message-ID: <35245.rc169477275@nixpkgs.nixlore.dev>
In-Reply-To: <35245.patch.2b3989f2f0a6@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev> <35245.patch.2b3989f2f0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#discussion_r169477275
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "masmu";
> +    repo = "pulseaudio-dlna";
> +    "rev" = "4472928dd23f274193f14289f59daec411023ab0";
> +    "sha256" = "1dfn7036vrq49kxv4an7rayypnm5dlawsf02pfsldw877hzdamqk";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ dbus-python docopt requests setproctitle protobuf psutil futures chardet notify2 netifaces pyroute2 lxml zeroconf ] ++ [ lame opusTools faac flac sox vorbisTools ];

Please split into multiple lines.
