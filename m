From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 1password init at version 0.4
Date: Tue, 08 May 2018 07:16:33 +0000
Message-ID: <40158.rc186636275@nixpkgs.nixlore.dev>
In-Reply-To: <40158.patch.804a503954e8@nixpkgs.nixlore.dev>
References: <40158@nixpkgs.nixlore.dev> <40158.patch.804a503954e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40158#discussion_r186636275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -D op $out/share/1password/op
> +
> +    # https://github.com/NixOS/patchelf/issues/66#issuecomment-267743051
> +    makeWrapper $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/op \
> +      --argv0 op \

Sometime programs are confused if argv0 is ld-linux-x86-64.so.2 instead of the original executable name.
So better be safe then sorry.
