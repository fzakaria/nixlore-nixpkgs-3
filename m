From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-stack-builder crashes with infinite recursion
Date: Tue, 13 Jun 2017 19:53:29 +0000
Message-ID: <26441.c308229207@nixpkgs.nixlore.dev>
In-Reply-To: <26441@nixpkgs.nixlore.dev>
References: <26441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26441#issuecomment-308229207
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks!

On Tue, 13 Jun 2017, 21:47 Will Fancher, <notifications@github.com> wrote:

> You have to provide a ghc argument. This line
> <https://github.com/NixOS/nixpkgs/blob/139b1377d4f9a8c943af79dd245ea9ecf6536567/pkgs/development/haskell-modules/generic-stack-builder.nix#L8>
> is supposed to make this unnecessary by providing a default ghc, but it's
> broken because ghc ? ghc ends up just referencing itself rather than the
> ghc binding from above (hence the infinite recursion).
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/26441#issuecomment-308227653>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAmWo9-UiVVxHZ8UrLJfk84VYvLf9Ag3ks5sDudRgaJpZM4NyXFO>
> .
>
