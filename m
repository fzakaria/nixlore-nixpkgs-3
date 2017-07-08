From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot search beamPackages
Date: Sat, 08 Jul 2017 09:57:23 +0000
Message-ID: <26279.c313846466@nixpkgs.nixlore.dev>
In-Reply-To: <26279@nixpkgs.nixlore.dev>
References: <26279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26279#issuecomment-313846466
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually leaning towards:
1) nuking beamPackages as they are now
2) implementing rebar2nix and mix2nix  (in both cases as plugins to Rebar3
and Mix) by factoring out code from hex2nix into common library and reusing
it from both plugins
3) adapting hex2nix to use the common library
4) upgrading all of the non-mass-imported Beam packages in nixpkgs
5) mass-importing beamPackages again using refreshed infrastructure.

Currently it's annoying to develop anything around Erlang and Elixir using
nixpkgs (it's does apply to work needed to be done in step 2 and 3). Maybe
step 4 could be done before step 2 actually... It will make development
easier.

What do you think?

On Jul 7, 2017 19:56, "Justin Wood" <notifications@github.com> wrote:

> @gleber <https://github.com/gleber> and myself are working on fixing this.
>
> #26381 <https://github.com/NixOS/nixpkgs/pull/26381>, #26668
> <https://github.com/NixOS/nixpkgs/pull/26668> and #26716
> <https://github.com/NixOS/nixpkgs/pull/26716> are efforts to fixup the
> BEAM ecosystem before fixing the hex2nix tool that the beamPackages are
> generated from.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/26279#issuecomment-313750915>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AACBoRwQDN_KF7yt3GTjoeGWNItmAuBRks5sLnFBgaJpZM4Nr89W>
> .
>
