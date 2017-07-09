From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sun, 09 Jul 2017 12:33:29 +0000
Message-ID: <27257.rc126303421@nixpkgs.nixlore.dev>
In-Reply-To: <27257.patch.3fc83370e0cd@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev> <27257.patch.3fc83370e0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#discussion_r126303421
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zipkin/default.nix b/pkgs/servers/monitoring/zipkin/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  buildCommand =
> +  ''
> +    mkdir -p $out/share/java
> +    cp ${src} $out/share/java/zipkin-server-${version}-exec.jar
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/zipkin \

Maybe that should be `$out/bin/zipkin-server`? I'm really not sure
