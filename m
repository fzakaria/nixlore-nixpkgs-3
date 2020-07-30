From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Thu, 30 Jul 2020 15:57:27 +0000
Message-ID: <79877.c666485224@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-666485224
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins are relatively easy to add, so that might be a good idea. cc
@edolstra

On Tue, Jul 28, 2020 at 11:04 PM Silvan Mosberger <notifications@github.com>
wrote:

> @Profpatsch <https://github.com/Profpatsch> It's unfortunately not that
> simple, because in the current code, no Nix builtin that would know the
> scope of supported arguments is called. I think it might be possible if we
> introduce a builtins.callFunctionIntersectingArgs f pkgs which would
> behave like f (builtins.intersectAttrs (builtins.functionArgs f) pkgs),
> but could support a better error message.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-665281821>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZXXWEW245NLZPEFQVLR544N7ANCNFSM4KTNQRHQ>
> .
>
