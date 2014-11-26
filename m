From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 20:49:31 +0000
Message-ID: <5140.c64708565@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140#issuecomment-64708565
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file conf.d/52-infinality.conf loads the upstream-default Infinality
> settings unconditionally. We should not do this for two reasons:
> 1. We don't set the environment variables the FreeType part of
> Infinality needs, so it's not actually activated! All the Infinality
> fontconfig settings will do without the environment variables is
> activate some font substitutions!

I wonder if these substitutions are the reason why I cannot get thin
font rendering of Deja Vu Sans Mono

> 1. The settings in infinality/infinality.conf are intended to be
>    user-customizable. We should have a NixOS module for this, but that's
>    impossible if fontconfig forcibly loads the upstream default config.

Yes, would be nice to remove this hard-coding.
