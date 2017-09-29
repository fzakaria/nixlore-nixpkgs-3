From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Fri, 29 Sep 2017 23:38:26 +0000
Message-ID: <29792.rc141988033@nixpkgs.nixlore.dev>
In-Reply-To: <29792.rc141963288@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.rc141963288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r141988033
X-GitHub-Login: nyarly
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

But: I don't know why it would work or not, so grain of salt.
