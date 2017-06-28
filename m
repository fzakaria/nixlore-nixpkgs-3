From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 28 Jun 2017 23:00:38 +0000
Message-ID: <25600.rc124677656@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124669537@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124669537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124677656
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    ffrp=$(patchelf --print-rpath $out/share/nylas-mail/libffmpeg.so)
> +    patchelf --set-rpath $ffrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
> +      $out/share/nylas-mail/libffmpeg.so
> +
> +    # Patch binaries
> +    binrp=$(patchelf --print-rpath $out/share/nylas-mail/nylas)
> +    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \

@johnramsden You are mistaken. Experiment in your terminal if you want or just add the quotes.
