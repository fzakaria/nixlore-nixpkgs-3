From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sun, 09 Jul 2017 12:31:25 +0000
Message-ID: <27257.rc126303387@nixpkgs.nixlore.dev>
In-Reply-To: <27257.patch.3fc83370e0cd@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev> <27257.patch.3fc83370e0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#discussion_r126303387
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zipkin/default.nix b/pkgs/servers/monitoring/zipkin/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/zipkin \
> +      --add-flags "-cp $out/share/java/zipkin-server-${version}-exec.jar org.springframework.boot.loader.JarLauncher"
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "Zipkin distributed tracing system";
> +    homepage = "http://zipkin.io/";
> +    license = licenses.asl20;

If you want to check: https://github.com/openzipkin/zipkin/blob/45600824c20f766ca6f99595df16b297ba043aa0/LICENSE
