From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Thu, 01 Nov 2018 20:24:20 +0000
Message-ID: <46760.rc230185126@nixpkgs.nixlore.dev>
In-Reply-To: <46760.rc230177758@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev> <46760.rc230177758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#discussion_r230185126
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/particl/particl-qt.nix b/pkgs/applications/altcoins/particl/particl-qt.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "--enable-usbdevice=yes"
> +    "--with-qt-bindir=${qtbase}/bin:${qttools}/bin:${qtbase.dev}/bin:${qttools.dev}/bin"
> +  ] ++ stdenv.lib.optionals (doCheck) [
> +    "--enable-gui-tests=yes"
> +  ];
> +
> +  # Parallel building become non-deterministic for particl-qt (see nixpkgs pr #46760)
> +  enableParallelBuiling = false;

Oh, me bad. Fixed it. Reported problem and it's fixed in current unstable version: https://github.com/particl/particl-core/commit/b620bad8ad31da77a54a47160ba46c7bbf736c6c
