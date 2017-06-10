From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vagrant_libvirt: init at 1.9.5
Date: Sat, 10 Jun 2017 13:11:58 +0000
Message-ID: <26202.rc121257088@nixpkgs.nixlore.dev>
In-Reply-To: <26202.patch.90a804c50af3@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev> <26202.patch.90a804c50af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202#discussion_r121257088
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -196,6 +197,14 @@ in
> [...]
> +  ruby-libvirt = attrs: {
> +    buildInputs = [ libvirt pkgconfig ];
> +    buildFlags = [
> +      "--with-libvirt-include=${libvirt}/include"
> +      "--with-libvirt-lib=${libvirt}/lib"
> +    ];
> +  };
> +

this bit could already be merged regardless of the rest
