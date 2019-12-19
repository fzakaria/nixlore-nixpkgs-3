From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Thu, 19 Dec 2019 18:26:17 +0000
Message-ID: <73532.c567606551@nixpkgs.nixlore.dev>
In-Reply-To: <73532@nixpkgs.nixlore.dev>
References: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-567606551
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 16 Dec 2019 03:47:37 -0800, adisbladis <notifications@github.com> wrote:
> @danbst Qt has a stable ABI, any binary linked against a 5.x release is compatible with newer 5.x releases, re-linking Zoom against 5.12 is fine.

I'm not saying you're wrong,
and I don't know what the explanation is "yet",
but something is going on...

I can confirm that while zoom-us on nixos-unstable
doesn't work w/SSO (this issue) the proposed overlay-esque
produced a zoom-us that *does* work. (?!)

Here's what I used succcessfully this morning
(for a meeting ending ~10 min ago :D):
```nix
{
  # suitable for overlay
  zoom-us-resurrected = let
    oldpkgs = import (fetchTarball channel:nixos-19.09) {};
    qt59 = oldpkgs.qt59;
    mkLibsForQt5 = oldpkgs.mkLibsForQt5;
    libsForQt59 = oldpkgs.recurseIntoAttrs (oldpkgs.lib.makeScope qt59.newScope
mkLibsForQt5);
  in libsForQt59.callPackage
<nixpkgs/pkgs/applications/networking/instant-messengers/zoom-us> { };
}
```
Which I put in a file `zoom.nix` and built it with `nix build -Lf zoom.nix`.
(I think it could be dropped in an overlay folder, but didn't try yet)

My `<nixpkgs>` is my own tree (eep), actually but is largely `master` but messier O:).

(given it worked for person posting the snippet, I doubt the differences matter?
but LMK if re-testing would help anything :))

>
> --
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-566028236Non-text part: text/html
