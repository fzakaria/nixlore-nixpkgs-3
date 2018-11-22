From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: update all versions
Date: Thu, 22 Nov 2018 00:04:18 +0000
Message-ID: <50874.rc235570500@nixpkgs.nixlore.dev>
In-Reply-To: <50874.patch.12322f048f46@nixpkgs.nixlore.dev>
References: <50874@nixpkgs.nixlore.dev> <50874.patch.12322f048f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50874#discussion_r235570500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
> @@ -1,16 +1,16 @@
> [...]
>  
>  let
>    common = {version, sha256, externals}: stdenv.mkDerivation rec {
>      inherit version;
>      name = "asterisk-${version}";
>  
> -    buildInputs = [ jansson libxml2 libxslt ncurses openssl sqlite utillinux dmidecode libuuid newt lua speex srtp wget curl iksemel ];
> +    buildInputs = [ jansson libedit libxml2 libxslt ncurses openssl sqlite utillinux dmidecode libuuid newt lua speex srtp wget curl iksemel pkgconfig ];

`pkgconfig` belongs to `nativeBuildInputs`. It would not hurt to add line breaks in this list.
