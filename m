From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig{,-proxy}: 2.14.4 -> 3.0.0, add build options customization
Date: Sun, 23 Feb 2020 23:32:42 +0000
Message-ID: <66646.rc383050291@nixpkgs.nixlore.dev>
In-Reply-To: <66646.patch.bfad16908b6e@nixpkgs.nixlore.dev>
References: <66646@nixpkgs.nixlore.dev> <66646.patch.bfad16908b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66646#discussion_r383050291
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/proxy.nix b/pkgs/applications/misc/xmrig/proxy.nix
> @@ -1,20 +1,27 @@
> [...]
>      repo = "xmrig-proxy";
>      rev = "v${version}";
> -    sha256 = "11q4w5ncyyf2vgrb64zlr01n3adyaxja2pcqm5id9if0nvwwn4ga";
> +    sha256 = "19rv5zmxwr3kmb2m3fas91aq1493cnkhvs88zcflnijr1ra218ks";
>    };
>  
> +  cmakeFlags = []
> +    ++ lib.optional (!tls) "-DWITH_TLS=OFF"

Here too

    cmakeFlags = [ "-DWITH_TLS=${if tls then "ON" else "OFF"}" ];
