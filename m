From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] mate-desktop: some fixes, improvements, and new packages
Date: Tue, 09 Jan 2018 02:39:10 +0000
Message-ID: <33039.rc160307717@nixpkgs.nixlore.dev>
In-Reply-To: <33039.rc160269597@nixpkgs.nixlore.dev>
References: <33039@nixpkgs.nixlore.dev> <33039.rc160269597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33039#discussion_r160307717
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/python-caja/default.nix b/pkgs/desktops/mate/python-caja/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [
> +    gtk3
> +    caja
> +    pythonPackages.python
> +    pythonPackages.pygobject3
> +  ];
> +
> +  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];

In the next updates I can abandon this bad pattern and follow your suggestion.
