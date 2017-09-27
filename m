From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Wed, 27 Sep 2017 03:22:41 +0000
Message-ID: <29792.rc141236636@nixpkgs.nixlore.dev>
In-Reply-To: <29792.patch.b62012fe2d4a@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.patch.b62012fe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r141236636
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkacat/default.nix b/pkgs/development/tools/kafkacat/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  buildInputs = [ zlib perl pkgconfig rdkafka yajl ];
> +
> +  configureFlags =  "--includedir=${rdkafka}/include/librdkafka";
> +
> +  meta = with stdenv.lib; {
> +    description = "generic non-JVM producer and consumer for Apache Kafka";

Also capitalize generic.
