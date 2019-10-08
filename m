From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 05:56:31 +0000
Message-ID: <70692.rc332345158@nixpkgs.nixlore.dev>
In-Reply-To: <70692.rc332333460@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev> <70692.rc332333460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692#discussion_r332345158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [ autoconf automake intltool libtool pkgconfig ];
> +  doCheck = true;
> +
> +  installPhase = ''
> +    make INSTALL_PREFIX=$out install
> +  '';

I apologize, `make PREFIX=${placeholder "out"}" install` is the default installPhase. what I meant was
```
makeFlags = [ "INSTALL_PREFIX=${placeholder "out"}" ];
```
