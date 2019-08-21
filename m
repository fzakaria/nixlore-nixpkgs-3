From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump libosinfo packages
Date: Wed, 21 Aug 2019 12:21:13 +0000
Message-ID: <67147.rc316153082@nixpkgs.nixlore.dev>
In-Reply-To: <67147.patch.f080d7afa224@nixpkgs.nixlore.dev>
References: <67147@nixpkgs.nixlore.dev> <67147.patch.f080d7afa224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67147#discussion_r316153082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osinfo-db-tools/default.nix b/pkgs/tools/misc/osinfo-db-tools/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://releases.pagure.org/libosinfo/${pname}-${version}.tar.gz";
> -    sha256 = "1pihjwajmahldxi3isnq6wcsbwj0hsnq8z5kp3w4j615ygrn0cgl";
> +    sha256 = "0x155d4hqz7mabgqvgydqjm9d8aabc78vr0v0pnsp9vkdlcv3mfh";
>    };
>  
>    nativeBuildInputs = [ pkgconfig intltool ];

Could you replace `intltool` with `gettext`? We forgot to do that when we upgraded to 1.4.0:

https://gitlab.com/libosinfo/libosinfo/blob/v1.4.0/NEWS#L9

Same for libosinfo.
