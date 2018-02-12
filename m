From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Mon, 12 Feb 2018 19:28:16 +0000
Message-ID: <34900.rc167661044@nixpkgs.nixlore.dev>
In-Reply-To: <34900.patch.0601c4e87231@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev> <34900.patch.0601c4e87231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#discussion_r167661044
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yokadi/default.nix b/pkgs/applications/misc/yokadi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    icalendar
> +    pycrypto
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line oriented, sqlite powered, todo-list";
> +    homepage = https://yokadi.github.io/index.html;
> +    license = licenses.gpl3;

It should be `licenses.gpl3Plus`. (See https://github.com/agateau/yokadi/blob/master/yokadi/__init__.py#L6)
