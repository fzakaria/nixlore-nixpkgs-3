From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not know how to unpack source archive ...
Date: Sat, 11 Nov 2017 13:04:36 +0000
Message-ID: <31464.c343663386@nixpkgs.nixlore.dev>
In-Reply-To: <31464@nixpkgs.nixlore.dev>
References: <31464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31464#issuecomment-343663386
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-repl says otherwise
:t fetchzip
a set
also I don't think postFetch helps since it is called after the unpackFile
command that will trigger the setup abort. I keep trying

2017-11-11 21:55 GMT+09:00 Orivej Desh <notifications@github.com>:

> fetchzip is not a derivation, it is a function that returns a derivation.
> The basic fetchrock may look like this:
>
> { url, sha256 }:lib.overrideDerivation (fetchzip ({
>   postFetch = ''your custom unpacker'';
> }))
>
> I have not tried it, please tell if you need more assistance.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/31464#issuecomment-343662841>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOnnsdaa4brmXuEqRsHRJIqcuizT-ks5s1Zk4gaJpZM4QY_UP>
> .
>
