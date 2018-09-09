From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow X and cli-only builds on Darwin
Date: Sun, 09 Sep 2018 23:09:41 +0000
Message-ID: <45988.c419751924@nixpkgs.nixlore.dev>
In-Reply-To: <45988@nixpkgs.nixlore.dev>
References: <45988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45988#issuecomment-419751924
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      ++ lib.optionals withX
>        [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg libungif libtiff librsvg libXft
> -        imagemagick gconf m17n_lib libotf ]
> +        imagemagick gconf ]
> +    ++ lib.optionals (stdenv.isLinux && withX) [ m17n_lib libotf ]
>      ++ lib.optional (withX && withGTK2) gtk2
>      ++ lib.optionals (withX && withGTK3) [ gtk3 gsettings-desktop-schemas ]

This looks strange to me. Can you build withX on Darwin?

Also /cc @matthewbauer
