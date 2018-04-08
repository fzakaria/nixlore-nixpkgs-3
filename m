From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 07:45:40 +0000
Message-ID: <38577.rc179938769@nixpkgs.nixlore.dev>
In-Reply-To: <38577.rc179937797@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev> <38577.rc179937797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#discussion_r179938769
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/openzwave/default.nix b/pkgs/misc/drivers/openzwave/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rm -r $out/nix
> +
> +    sed -i "s#pcfile=#pcfile=$out/#" $out/bin/ozw_config
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "C++ library to control Z-Wave Networks via a USB Z-Wave Controller";
> +    homepage = https://github.com/OpenZWave/open-zwave;

I've honestly missed that that one exists because it's not coming up top when I've been doing searches :D
