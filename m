From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trellis, yosys, nextpnr: update
Date: Wed, 10 Apr 2019 19:34:01 +0000
Message-ID: <59237.rc274123329@nixpkgs.nixlore.dev>
In-Reply-To: <59237.patch.4ba141152717@nixpkgs.nixlore.dev>
References: <59237@nixpkgs.nixlore.dev> <59237.patch.4ba141152717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59237#discussion_r274123329
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -1,11 +1,7 @@
> [...]
> -, boost, python3
> +, boost, python3, eigen
>  , icestorm, trellis
> -
> -# TODO(thoughtpolice) Currently the GUI build seems broken at runtime on my
> -# laptop (and over a remote X server on my server...), so mark it broken for
> -# now, with intent to fix later.
> -, enableGui ? false

I'd prefer if this was left in. I should have updated the comment, but: the reason this is still gated is because the NextPNR GUI is broken with QT 5.12, but it is *not* broken with QT 5.11. I do not know the reasons for this.

Now, normally, that wouldn't be a problem, after all, Nix is supposed to handle this. But the thing is, the only reason we even *have* qt511 is for Darwin support -- Qt 5.12 is broken there for now. On Linux, qt512 is not only the default, but there are *no* other packages other than nextpnr which require qt511.

So the reason I left it out is: it's an odd duck that is the only Linux package that needs an older QT. In the event we move to qt 5.12 (e.g. it's fixed on Darwin, or 5.13 is fixed and we move there), I would prefer not to hold up everything on nextpnr, which is a non-critical package. But at the same time, just bumping it breaks the UX, which is really unfortunate. I wasn't sure what time-table we were on for removing/updating QT versions either, so in lieu of debugging things, I left this as is.

This is a long way of saying: I think we should fix the GUI on 5.12, and *only then* enable it by default.
