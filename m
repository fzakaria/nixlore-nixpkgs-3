From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: Fix locale problem on NixOS
Date: Wed, 04 Oct 2017 12:23:58 +0000
Message-ID: <30064.c334138081@nixpkgs.nixlore.dev>
In-Reply-To: <30064@nixpkgs.nixlore.dev>
References: <30064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30064#issuecomment-334138081
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I'll do that. I assumed that there's some magical generic solution :)

On 4 Oct 2017 09:18, "Jörg Thalheim" <notifications@github.com> wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/development/interpreters/elixir/generic-builder.nix
> <https://github.com/NixOS/nixpkgs/pull/30064#discussion_r142595866>:
>
> > @@ -22,6 +22,7 @@ in
>
>      buildInputs = [ erlang rebar makeWrapper ];
>
> +    LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
>
> You can make add conditionally depending on the platform using
> stdenv.isLinux.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/30064#discussion_r142595866>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AACBocZerQWm3fGn3VQsHzEERnWKgnD_ks5sozE8gaJpZM4Psc3L>
> .
>
