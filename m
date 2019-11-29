From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Fri, 29 Nov 2019 22:54:07 +0000
Message-ID: <74656.c559891460@nixpkgs.nixlore.dev>
In-Reply-To: <74656@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#issuecomment-559891460
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, please feel free to remove me from maintainers. I'm not maintaining
anything or even running NixOS currently (compatibility issues).

On Sat, Nov 30, 2019, 00:28 Elyhaka <notifications@github.com> wrote:

> *@Elyhaka* commented on this pull request.
> ------------------------------
>
> In pkgs/development/libraries/libfprint-thinkpad/default.nix
> <https://github.com/NixOS/nixpkgs/pull/74656#discussion_r352251999>:
>
> > +  mesonFlags = [
> +    "-Dudev_rules_dir=${placeholder "out"}/lib/udev/rules.d"
> +    "-Dx11-examples=false"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace libfprint/meson.build \
> +      --replace /bin/echo ${coreutils}/bin/echo
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://fprint.freedesktop.org/;
> +    description = "A library designed to make it easy to add support for consumer fingerprint readers";
> +    license = licenses.lgpl21;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ abbradar ];
>
> Okay, I keep it with Cirza as the maintainer.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/74656?email_source=notifications&email_token=AAQIQFYAUMT2KHKZPH5VY4DQWGJSHA5CNFSM4JTCGL5KYY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCNOQKWI#discussion_r352251999>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQIQF7HV6KBQ5H3ZUXEYF3QWGJSHANCNFSM4JTCGL5A>
> .
>
