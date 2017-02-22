From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptask: init at 1.0.0
Date: Wed, 22 Feb 2017 06:13:46 +0000
Message-ID: <23062.rc102390325@nixpkgs.nixlore.dev>
In-Reply-To: <23062.patch.ea27b15d0e84@nixpkgs.nixlore.dev>
References: <23062@nixpkgs.nixlore.dev> <23062.patch.ea27b15d0e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23062#discussion_r102390325
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ptask/default.nix b/pkgs/applications/misc/ptask/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  name = "ptask-1.0.0";
> +
> +  src = fetchurl {
> +    url = "http://wpitchoune.net/ptask/files/${name}.tar.gz";
> +    sha256 = "13nirr7b29bv3w2zc8zxphhmc9ayhs61i11jl4819nabk7vy1kdq";
> +  };
> +
> +  buildInputs = [ pkgconfig makeWrapper gtk3 json_c ];

`pkgconfig` and `makeWrapper` are `nativeBuildInputs`.
