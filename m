From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-sdk: init at 0.33.4
Date: Fri, 24 Aug 2018 01:33:01 +0000
Message-ID: <45320.c415623610@nixpkgs.nixlore.dev>
In-Reply-To: <45320@nixpkgs.nixlore.dev>
References: <45320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45320#issuecomment-415623610
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops :) will update with a revised patch as soon as I to my computer.

On Fri, Aug 24, 2018, 4:58 AM xeji <notifications@github.com> wrote:

> *@xeji* commented on this pull request.
> ------------------------------
>
> In pkgs/development/tools/nwjs/default.nix
> <https://github.com/NixOS/nixpkgs/pull/45320#discussion_r212455171>:
>
> > @@ -32,11 +33,16 @@ in stdenv.mkDerivation rec {
>    name = "nwjs-${version}";
>    version = "0.32.1";
>
> -  src = fetchurl {
> +  src = if sdk then fetchurl {
>      url = "https://dl.nwjs.io/v${version}/nwjs-v${version}-linux-${bits}.tar.gz";
>
> Now sdk=true downloads the normal version and sdk=false the sdk version.
> You sure? 😄
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/45320#pullrequestreview-149095052>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAABxFGrB5WRNihEDibdbetp5xtm83Qvks5uTxeNgaJpZM4WCzyE>
> .
>
