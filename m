From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Fri, 06 Jun 2025 11:10:42 +0000
Message-ID: <61575.c2948914883@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2948914883
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or, alternatively, switch away from musl back to glibc for pkgsStatic, because IIUC that supports dlopen with static binaries.

glibc upstream does not really want to support the static linking use case, and various things do not work then (including bugs on the glibc bugtracker that haven't been looked at for a long time specifically because the upstream authors consider static lining not worthwhile).

Some resources:

* https://developers.redhat.com/articles/2023/08/31/how-we-ensure-statically-linked-applications-stay-way#
  * The [upstream glibc mailing list message](https://sourceware.org/pipermail/libc-alpha/2023-May/148682.html) for improvement in that regard received no reply from 2023 till now (2025).
* https://github.com/haskell/haskell-language-server/issues/2431#issuecomment-985880838
* https://stackoverflow.com/questions/57476533/why-is-statically-linking-glibc-discouraged/57478728#57478728
* https://bugzilla.redhat.com/show_bug.cgi?id=1433347#c2
  > Note that static linking is unsupported on Red Hat Enterprise Linux (as glibc-static is in the Optional channels).
  * That doesn't mean that they are against fixes ("unsupported" here probably just means you won't get Red Hat official support for it as part of your Red Hat subscription), but it also means they don't have too much incentive to work on this. While for musl, good static linking is an explicit high-priority goal.
* https://old.reddit.com/r/Zig/comments/1fvgcw2/why_does_zig_segfault_when_static_linking_glibc/lqbovyb/
  > I'm not sure you quite appreciate just how broken glibc-static is.  It's not "we don't test this, use at your own risk, tier 4 platform" broken.
  * Ulrich Drepper (long-time glibc maintainer) wrote [Static Linking Considered Harmful](https://www.akkadia.org/drepper/no_static_linking.html) and that mentality has not been reversed in actions in glibc yet.
* So, quite likely, any much would be very much on their own when encountering any glibc-static bugs.

That said, Rust seems to have a target for static glibc: https://github.com/rust-lang/rust/pull/77386

* https://github.com/rust-lang/rust/issues/65447#issuecomment-578025270

But still, until the main issues above change, glibc is probably not a good foundation for static linking (but of course fine to have as an option in nixpkgs).
