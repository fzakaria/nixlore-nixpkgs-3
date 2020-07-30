From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Thu, 30 Jul 2020 15:35:10 +0000
Message-ID: <78449.c666464482@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-666464482
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I go about wrapping it in case I encounter something like this
in the future? Can I even touch the part which prints the file errors?

No, this is the `Debug` or `Display` instance of `std::io::ErrorKind`.

There has to be other rust users that have solved this problem to some
satisfaction. My best guess is wrapping `std::io::Error` into a struct/enum
that is constructed using the path when applicable. It’s a rather invasive
change that has to be threaded through the application code however.

On Wed, Jul 29, 2020 at 5:32 PM Atemu <notifications@github.com> wrote:

> I eventually found the culprits using lots of straceing and the rust
> parts build sucessfully now. I haven't been able to build the whole program
> to test their correctness yet however.
>
> How would I go about wrapping it in case I encounter something like this
> in the future? Can I even touch the part which prints the file errors?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-665735931>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZVHDQLMIAIES76KYALR6A6JVANCNFSM4KLNTASA>
> .
>
