From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqmlbind: init at 0.2.0
Date: Mon, 06 Mar 2017 10:22:26 +0000
Message-ID: <23547.rc104382090@nixpkgs.nixlore.dev>
In-Reply-To: <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev> <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547#discussion_r104382090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [ doxygen ];
> +  buildInputs = [ libxml2 qt57.full ];
> +
> +  preBuild = ''
> +    pushd .
> +    doxygen Doxyfile
> +    popd

`pushd .` is a no-op here and can be removed.
