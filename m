From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbgui: init at 0.9.0.1
Date: Thu, 23 Nov 2017 12:22:09 +0000
Message-ID: <31959.rc152787851@nixpkgs.nixlore.dev>
In-Reply-To: <31959.patch.fcec492c622f@nixpkgs.nixlore.dev>
References: <31959@nixpkgs.nixlore.dev> <31959.patch.fcec492c622f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31959#discussion_r152787851
X-GitHub-Login: Mic92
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

This fixes tests for me as well. The only disadvantage I see that this method is not available on darwin (and maybe not required?). Can you make this optional on linux:

```
preCheck = lib.optionalString stdenv.isLinux ''
      export NIX_REDIRECTS=/etc/protocols=${pkgs.iana-etc}/etc/protocols \
             LD_PRELOAD=${pkgs.libredirect}/lib/libredirect.so
'';
```

then we can check with our pr bot, if it builds on darwin.
