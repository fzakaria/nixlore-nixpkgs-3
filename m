From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Fri, 29 Sep 2017 21:21:44 +0000
Message-ID: <29792.rc141971233@nixpkgs.nixlore.dev>
In-Reply-To: <29792.rc141963288@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.rc141963288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r141971233
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkacat/default.nix b/pkgs/development/tools/kafkacat/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "kafkacat";
> +    rev = "${version}";
> +    sha256 = "1fgs04rclgfwri6vd9lj0mw545nmscav9p6kh7r28k5ap2g0gak5";
> +  };
> +
> +  buildInputs = [ zlib perl pkgconfig rdkafka yajl ];
> +
> +  configureFlags =  "--includedir=${rdkafka}/include/librdkafka";

You did not need this; I've removed this line.
Both `${rdkafka}/include` and `${yajl}/include` are made available for the build. Since `kafkacat` uses `#include <librdkafka/rdkafka.h>`, this is enough. However, if `kafkacat` used `#include <rdkafka.h>` instead, `${rdkafka}/include/librdkafka` wouldn't be available by default and you'd have to help `kafkacat` find that header with `--includedir=${rdkafka}/include/librdkafka`.
