From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: init at v3.0.0
Date: Thu, 06 Sep 2018 16:00:22 +0000
Message-ID: <46112.c419148936@nixpkgs.nixlore.dev>
In-Reply-To: <46112@nixpkgs.nixlore.dev>
References: <46112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46112#issuecomment-419148936
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a README in the project's original page. Could that be reused here
or should that go to to the XML docs?

It doesn't yet include the explanation of "what for", only the "how".

P.S. I initially wanted this to be merely another fetched package, but now
I understand why import-from-derivation isn't desirable.

On Thu., 6 Sep. 2018, 5:05 pm Servilio Afre Puentes, <
notifications@github.com> wrote:

> *@afrepues* requested changes on this pull request.
>
> Can you please document more what the code does and how it is supposed to
> be used?
> ------------------------------
>
> In pkgs/build-support/nix-gitignore/default.nix
> <https://github.com/NixOS/nixpkgs/pull/46112#discussion_r215629309>:
>
> > @@ -0,0 +1,113 @@
> +{ lib }:
> +
> +# An interesting bit from the gitignore(5):
> +# - A slash followed by two consecutive asterisks then a slash matches
> +# - zero or more directories. For example, "a/**/b" matches "a/b",
> +# - "a/x/b", "a/x/y/b" and so on.
> +
> +with builtins;
> +
> +let
> +  debug = a: trace a a;
> +  tail = l: elemAt l ((length l) - 1);
>
> As there is a tail function in builtins already, I recommend that you use
> a different name to make the code easier to read.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/46112#pullrequestreview-152935050>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAOWixYmMJWKG_KRZl7X-9Lc2mesbU_kks5uYSvEgaJpZM4WbdAI>
> .
>
