From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix/tryton update
Date: Thu, 17 May 2018 06:44:42 +0000
Message-ID: <40606.rc188852814@nixpkgs.nixlore.dev>
In-Reply-To: <40606.patch.31ebb53b1205@nixpkgs.nixlore.dev>
References: <40606@nixpkgs.nixlore.dev> <40606.patch.31ebb53b1205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40606#discussion_r188852814
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/goocalendar/default.nix b/pkgs/development/python-modules/goocalendar/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    gtk3
> +    goocanvas2
> +  ];
> +  meta = with stdenv.lib; {
> +    description = "A calendar widget for GTK using PyGoocanvas.";
> +    homepage    = https://goocalendar.tryton.org/;
> +    license     = licenses.gpl2;
> +    platforms   = platforms.all;

Drop this line, `platforms` is set automatically.
