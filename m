From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix hw-kafka-client haskell package
Date: Fri, 08 Sep 2017 11:55:22 +0000
Message-ID: <29109.rc137772285@nixpkgs.nixlore.dev>
In-Reply-To: <29109.patch.94ba1c02f6aa@nixpkgs.nixlore.dev>
References: <29109@nixpkgs.nixlore.dev> <29109.patch.94ba1c02f6aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29109#discussion_r137772285
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -105,6 +105,11 @@ self: super: builtins.intersectAttrs super {
>      configureFlags =  "--extra-include-dirs=${pkgs.rdkafka}/include/librdkafka";
>    });
>  
> +  hw-kafka-client = overrideCabal super.hw-kafka-client (drv: {
> +    preConfigure = "sed -i -e /extra-lib-dirs/d -e /include-dirs/d -e /librdkafka/d hw-kafka-client.cabal";

Please add a comment at the top explaining why those lines need to be deleted. Also, it would be nice to report that issue upstream (and possibly add a comment referring to that Github ticket, too).
