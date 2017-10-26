From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090: init at bff92c4
Date: Thu, 26 Oct 2017 12:47:17 +0000
Message-ID: <30559.rc147130129@nixpkgs.nixlore.dev>
In-Reply-To: <30559.rc146969223@nixpkgs.nixlore.dev>
References: <30559@nixpkgs.nixlore.dev> <30559.rc146969223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30559#discussion_r147130129
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dump1090/default.nix b/pkgs/applications/misc/dump1090/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "MalcolmRobb";
> +    repo = "dump1090";
> +    rev = "bff92c4ad772a0a8d433f788d39dae97e00e4dbe";
> +    sha256 = "06aaj9gpz5v4qzvnp8xf18wdfclp0jvn3hflls79ly46gz2dh9hy";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ gnumake libusb rtl-sdr ];

Ah, good point.  I have dropped `gnumake` and updated the PR.
