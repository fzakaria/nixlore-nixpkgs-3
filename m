From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Thu, 26 Dec 2019 04:51:17 +0000
Message-ID: <76321.rc361367270@nixpkgs.nixlore.dev>
In-Reply-To: <76321.rc361134986@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.rc361134986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361367270
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,66 @@
> [...]
> +mkDerivation rec {
> +  pname = "pulseuadio-qpaeq-${version}";
> +  version = "13.0";
> +
> +  /* src = fetchurl {
> +    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
> +    sha256 = "0mw0ybrqj7hvf8lqs5gjzip464hfnixw453lr0mqzlng3b5266wn";
> +  }; */

You would then set `${pulseaudio.src.name}/src/utils` or something.
