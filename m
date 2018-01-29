From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.8 -> 4.1.1
Date: Mon, 29 Jan 2018 05:42:12 +0000
Message-ID: <34367.rc164339839@nixpkgs.nixlore.dev>
In-Reply-To: <34367.rc164318342@nixpkgs.nixlore.dev>
References: <34367@nixpkgs.nixlore.dev> <34367.rc164318342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34367#discussion_r164339839
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
> @@ -1,28 +1,25 @@
> [...]
> +    sha256 = "0srrw726qpwg69v75dwbxab9hk73x1wia4rcnmf7g5qr2k3h7swg";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
>      boost openssl systemd
> -  ] ++ optional enableLua [ lua luajit ]
> -    ++ optional enableProtoBuf protobuf;

Uh, to me it's suspicious to have *both* lua and luajit, as they're two different implementations of the same language.
