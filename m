From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 18:31:51 +0000
Message-ID: <31137.rc148623048@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc148601888@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc148601888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r148623048
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/sencha-bare.nix b/pkgs/applications/networking/instant-messengers/rambox/sencha-bare.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    ./SenchaCmd*.sh -q -dir $out -varfile sencha.varfile
> +    rm $out/shell-wrapper.sh $out/Uninstaller
> +  '';
> +
> +  meta = with stdenv.lib; {

Yeah, it should be `licenses.unfree`.
