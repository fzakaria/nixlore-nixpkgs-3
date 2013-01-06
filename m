From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bup: Impure dependency on par2
Date: Sun, 06 Jan 2013 17:55:51 +0000
Message-ID: <248.c11931534@nixpkgs.nixlore.dev>
In-Reply-To: <248@nixpkgs.nixlore.dev>
References: <248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248#issuecomment-11931534
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aristid Breitkreuz notifications@github.com writes:

> bup uses par2 if it is available in PATH. Isn't that a nasty impurity? Not sure how to fix that
> though...

Yes, I thought of this, but didn't think it would matter.

A lot of other programs do such things (dynamically determine what's
available) for optional features. "mc" will for example try to use
"zip", "word2txt" "dpkg" and others if such features are requested.

As these dependencies are optional, having nix purify them will lead to
them becoming mandatory dependencies.
The only way around this is to make these purity-fixes optional (at the
nix expression level) as well.

I pushed out a "fix" at
https://github.com/NixOS/nixpkgs/commit/fbeb84b28895f941fe414ef06df1274f30e469cf

If you install through nix-env, you can enable the optional feature by
putting something like this in your ~/.nixpkgs/config.nix:
{ bup.par2Support = true;
}

If you install through an expression (environment.systemPackages for
example), you can just use (pkgs.bup.override { par2Support = true; })

> CC @bluescreen303
> 
> —
> Reply to this email directly or view it on GitHub.
> 
> *
