From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Sat, 30 Sep 2017 05:41:36 +0000
Message-ID: <29792.rc141998754@nixpkgs.nixlore.dev>
In-Reply-To: <29792.rc141963288@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.rc141963288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r141998754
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

Certainly I've built it. If this include were necessary, the error would have looked like this:
```
In file included from kafkacat.c:50:0:
kafkacat.h:35:21: fatal error: rdkafka.h: No such file or directory
 #include <rdkafka.h>
                     ^
compilation terminated.
make: *** [mklove/Makefile.base:77: kafkacat.o] Error 1
```
