From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbgui: init at 0.9.0.1
Date: Thu, 23 Nov 2017 13:20:35 +0000
Message-ID: <31959.rc152798807@nixpkgs.nixlore.dev>
In-Reply-To: <31959.rc152787851@nixpkgs.nixlore.dev>
References: <31959@nixpkgs.nixlore.dev> <31959.rc152787851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31959#discussion_r152798807
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +        --prefix PATH : ${stdenv.lib.makeBinPath [ gdb ]}
> +    '';
> +
> +    # make /etc/protocols accessible to fix socket.getprotobyname('tcp') in sandbox
> +    preCheck = ''
> +      export NIX_REDIRECTS=/etc/protocols=${pkgs.iana-etc}/etc/protocols \
> +             LD_PRELOAD=${pkgs.libredirect}/lib/libredirect.so
> +    '';

Thanks, amended!
