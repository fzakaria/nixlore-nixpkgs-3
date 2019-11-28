From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: 2019.3.46 -> 2019.4.1
Date: Thu, 28 Nov 2019 13:36:06 +0000
Message-ID: <73974.rc351781960@nixpkgs.nixlore.dev>
In-Reply-To: <73974.rc351719349@nixpkgs.nixlore.dev>
References: <73974@nixpkgs.nixlore.dev> <73974.rc351719349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73974#discussion_r351781960
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -1,77 +1,29 @@
> [...]
> -    EOF
> -
> -    chmod +x $out/bin/sourcetrail
> -
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ boost168 cmake qt512.qtbase qt512.qtsvg ];
> +  buildInputs = [ dbus expat git openssl python3 zlib ];

https://github.com/CoatiSoftware/Sourcetrail#git
