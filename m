From: "mbarak" <mbarak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 16:06:13 +0000
Message-ID: <83779.c606091462@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606091462
X-GitHub-Login: mbarak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added debase to the default set of gems by adding it to the gemfile in
with-packages. I managed to import it in a ruby repl.

Does that affect your suggestion?

On Mon., Mar. 30, 2020, 12:00 p.m. zimbatm, <notifications@github.com>
wrote:

> Indeed. debase probably needs to be added to the ruby-debug-ide
> buildInputs. This scenario is not super well supported. Basically you want
> package debase, then inject it back into the bundlerApp useing the
> gemConfig attribute.
>
> { bundlerApp, defaultGemConfig
> , debase // Packaged separately.
> }:
> bundlerApp {
>   gemConfig = defaultGemConfig // {
>     ruby-debug-ide = attrs: {
>       buildInputs = [ debase ];
>     };
>   };
> }
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606088112>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA7J7B5ZCK44ELPMBL5QYTRKC6ZXANCNFSM4LWULGOA>
> .
>
