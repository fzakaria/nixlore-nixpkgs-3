From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sun, 09 Jul 2017 15:55:05 +0000
Message-ID: <27257.rc126308517@nixpkgs.nixlore.dev>
In-Reply-To: <27257.rc126303421@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev> <27257.rc126303421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#discussion_r126308517
X-GitHub-Login: Mic92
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

Probably naming after the jar is better (`zipkin-server`). But the best thing to do, is to stick to upstream's default, if they use wrapper on other platforms.
