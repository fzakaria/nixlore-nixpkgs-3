From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Mon, 30 Jan 2017 22:50:18 +0000
Message-ID: <21734.c276217513@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-276217513
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But even today they are very rarely literal strings, as people very
regularly splice the package name and version into various parts of the
URL. Furthermore, I'm not saying we should obfuscate it, but in many cases
there are very repetitive patterns between sets of related packages (some
releases are unnecessarily granular, or an organization has a very regular
pattern), for example with LLVM or the Apple source releases, and it
clutters up expressions to write the same fetchurl/fetchFromGitHub
boilerplate over and over again. We also have no good way to prevent people
from abstracting that sort of thing (and they have demonstrated repeatedly
that they will do that) so I'd much rather restrict ourselves to a domain
that we know ahead of time will always work. Nix is good at specifying
arbitrary structures, but when there's a very clear domain model for
external dependencies, I see very little downside to specifying those
dependencies explicitly in terms of that model. Keeping everything "in the
same language" is great until you want a machine to touch it, and that's
where we are today.
On Mon, Jan 30, 2017 at 23:43 David Grayson <notifications@github.com>
wrote:

> A language with lambdas/abstraction like Nix, even if we had easy AST
> manipulation tools, is fundamentally harder/impossible to programmatically
> modify because people can write something equivalent to a given expression
> in a bajillion ways, some of which don't even obviously terminate
>
> @copumpkin <https://github.com/copumpkin> For the sake of
> human-readability, I would say that you should be structuring your Nix
> expressions in a way where it is somewhat easy to tell what sources could
> be downloaded. And if you do that, I don't think it's too hard to have a
> computer program parse it and update it.
>
> I don't think you should be doing something too complex to calculate the
> URL of some source code or its hash. I think it is not an unbearable
> restriction if all source URLs have to be literal strings that are directly
> passed to arguments of a fetchgit, fetchurl, or a similar function. You
> can still store those fetchgit calls in some higher-level data structure
> and manipulate them in a billion ways.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-276216018>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPxv0zf1duDqtwG1H9XtDYybNjPnrks5rXmeigaJpZM4Ldaga>
> .
>
