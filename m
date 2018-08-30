From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 15:48:02 +0000
Message-ID: <45778.rc214084047@nixpkgs.nixlore.dev>
In-Reply-To: <45778.rc214074447@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev> <45778.rc214074447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#discussion_r214084047
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kythe/default.nix b/pkgs/development/tools/kythe/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cd tools
> +    for exe in http_server \
> +                kythe read_entries triples verifier \
> +                write_entries write_tables; do
> +      echo "Patching:" $exe
> +      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $exe
> +      patchelf --set-rpath "${stdenv.cc.cc.lib}/lib64" $exe
> +    done

I tried and it didn't work. I actually wrote this patch over a year ago so I can't remember the precise details of how I came to these invocations but they still work for my use case.
