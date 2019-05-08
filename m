From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seabreeze: init at 0.6.0
Date: Wed, 08 May 2019 04:56:39 +0000
Message-ID: <61047.rc281913023@nixpkgs.nixlore.dev>
In-Reply-To: <61047.rc281833631@nixpkgs.nixlore.dev>
References: <61047@nixpkgs.nixlore.dev> <61047.rc281833631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61047#discussion_r281913023
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  outputs = [ "out" "udev" ];
> +
> +  postInstall = ''
> +    mkdir -p $udev/lib/udev/rules.d
> +    cp misc/10-oceanoptics.rules $udev/lib/udev/rules.d/10-oceanoptics.rules
> +  '';
> +
> +  doCheck = false;

underlying c libraries are tested and fail, (c libs are used with anaconda, which we don't care about as we use the alternative path, being that of `pyusb`).
