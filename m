From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Tue, 01 May 2018 08:44:41 +0000
Message-ID: <39358.rc185186816@nixpkgs.nixlore.dev>
In-Reply-To: <39358.patch.b41f0a41b927@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.patch.b41f0a41b927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r185186816
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hitch/default.nix b/pkgs/servers/hitch/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = "https://hitch-tls.org/source/${name}.tar.gz";
> +    sha256 = "1hqs5p69gr1lb3xldbrgq7d6d0vk4za0wpizlzybn98cv68acaym";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ docutils libev openssl ];
> +
> +  outputs = [ "bin" "out" "doc" "man" ];

`out` is empty. You can drop `bin`, so hitch stays in `out`.
