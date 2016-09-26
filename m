From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxml++: add 3.0.0
Date: Mon, 26 Sep 2016 08:57:06 +0000
Message-ID: <18969.rc80432129@nixpkgs.nixlore.dev>
In-Reply-To: <18969.patch.8843c40b1ae4@nixpkgs.nixlore.dev>
References: <18969@nixpkgs.nixlore.dev> <18969.patch.8843c40b1ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18969#discussion_r80432129
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ libxml2 ];
> +
> +  meta = {
> +    homepage = http://libxmlplusplus.sourceforge.net/;
> +    description = "C++ wrapper for the libxml2 XML parser library, version 3";
> +    license = "LGPLv2+";
> +    maintainers = with stdenv.maintainers; [ ];

Do you want to maintain this? `platforms` attribute is missing.
license should be:

`
license = licenses.lgpl2Plus;
`
