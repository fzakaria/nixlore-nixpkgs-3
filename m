From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osinfo-db-tools: 1.6.0 -> 1.7.0, osinfo-db: 20200214 -> 20200515, libosinfo: fix test
Date: Sat, 28 Mar 2020 13:44:32 +0000
Message-ID: <83534.rc399664150@nixpkgs.nixlore.dev>
In-Reply-To: <83534.rc399663353@nixpkgs.nixlore.dev>
References: <83534@nixpkgs.nixlore.dev> <83534.rc399663353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83534#discussion_r399664150
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osinfo-db-tools/default.nix b/pkgs/tools/misc/osinfo-db-tools/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -    url = "https://releases.pagure.org/libosinfo/${pname}-${version}.tar.gz";
> -    sha256 = "0x155d4hqz7mabgqvgydqjm9d8aabc78vr0v0pnsp9vkdlcv3mfh";
> +    url = "https://releases.pagure.org/libosinfo/${pname}-${version}.tar.xz";
> +    sha256 = "08x8mrafphyll0d35xdc143rip3ahrz6bmzhc85nwhq7yk2vxpab";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig gettext perl ];
> +  nativeBuildInputs = [ meson ninja pkgconfig gettext perl python3 ];

Yes, for tests: https://gitlab.com/libosinfo/osinfo-db-tools/-/blob/master/README
