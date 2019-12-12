From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xandikos: init at 0.1.0
Date: Thu, 12 Dec 2019 21:06:43 +0000
Message-ID: <75532.rc357370977@nixpkgs.nixlore.dev>
In-Reply-To: <75532.patch.89674bd73d54@nixpkgs.nixlore.dev>
References: <75532@nixpkgs.nixlore.dev> <75532.patch.89674bd73d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75532#discussion_r357370977
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Lightweight CalDAV/CardDAV server";
> +    homepage = "https://github.com/jelmer/xandikos";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ "0x4A6F" ];
> +    platforms = platforms.all;

Do we need to specify platforms here, i think `buildPythonApplication` sets the supported python platforms by ddefault
