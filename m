From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Tue, 26 Sep 2017 06:27:54 +0000
Message-ID: <29792.rc140966586@nixpkgs.nixlore.dev>
In-Reply-To: <29792.patch.b62012fe2d4a@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.patch.b62012fe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r140966586
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkacat/default.nix b/pkgs/development/tools/kafkacat/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # NIX_CFLAGS_COMPILE = "-Wno-error=strict-overflow";
> +
> +  # configureFlags = stdenv.lib.optionals stdenv.isDarwin [ "--disable-ssl" ];
> +  configureFlags =  "--includedir=${rdkafka}/include/librdkafka";
> +
> +  meta = with stdenv.lib; {
> +    description = "kafkacat - generic non-JVM producer and consumer for Apache Kafka";

Description should not start with the package name.
