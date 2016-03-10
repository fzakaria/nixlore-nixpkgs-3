From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 10 Mar 2016 20:17:01 +0000
Message-ID: <13819.c195029871@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195029871
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try using my updater. Its not precise at adding new dependencies
or removing old ones, but it will update everything
On Thu, Mar 10, 2016 at 12:01 PM Charles Strahan notifications@github.com
wrote:

> @edolstra https://github.com/edolstra
> 
> It introduces yet another auto-update mechanism, and we already have a lot
> of those, most of them only used by the person who introduced them. (E.g.
> gnupdate, the .upstream files, language-specific mechanisms...) This too
> raises the burden for someone else to modify a package because they have to
> figure out how the particular auto-updater for that package works.
> 
> With what I propose, we won't lose the ability to continue updating
> packages as we currently do, that is, manually. When a tool is created, I
> would definitely want to see it documented, so people could benefit from
> it. Unlike the Haskell case, however, we _could_ continue to update
> packages by hand without having them clobbered and rolled back upon running
> an update tool (which is something I've had happen long ago when I first
> tried contributing something Haskell related).
> 
> It introduces the notion of writing packages in JSON format rather than as
> Nix expressions.
> 
> I could make the format Nix, and just parse (or evaluate) the file in the
> (as of yet hypothetical) tool I suggest using to update package revisions.
> 
> This too raises the burden for someone else to modify a package because
> they have to figure out how the particular auto-updater for that package
> works. We should really come up with a universal auto-update tool, or at
> least a standard for what they should do (e.g. update Nix expressions in
> place or overwrite an external version file?).
> 
> If it's possible to pull off a single, universal updater, then I agree --
> that sounds great. However, I think that's a monumental effort, vs creating
> a few specialized tools, and providing really good documentation on how to
> use them (which is precisely what I intend to do once I've written such a
> tool, but that comes next). I would argue that the burden of needing to
> know how to use a tool for automated or assisted updates far outweighs the
> present burden of updating Go packages.
> 
> It further entrenches go-packages.nix, which I already objected to when it
> was introduced. We don't have a giant c-packages.nix for everything written
> in C either.
> 
> Speaking of burden, I think there's an important difference to keep in
> mind between Go and C packages. The release cycle for C libs usually spans
> something between months and years; the go release cycle is effectively
> each commit -- if you don't keep up with changes, your stuff is broken. One
> change in a single library causes a cascade of required version bumps. C
> libs have versioned releases; Go packages don't.
> 
> Trying to keep up with changes by hand is going to become an intractable
> ordeal as we package more Go packages. I wanted to update serf, consul
> and vault for a presentation I planned to give at work at the beginning
> of this week (totally missed that goal), and updating serf alone took
> over 2 hours of my time. As is evidenced by my previous work updating other
> C libs and apps, the C ecosystem usually requires just a couple minutes of
> effort to find the latest version, update the version in the nix expression
> (which is usually sufficient to update the url), do a quick nix-prefetch-url
> -A somePackage.src and plug the resulting sha256 back into the
> expression. In the go world, I would literally draw a pentagram on the
> ground and shower myself in goat's blood if it would somehow let me update
> Go packages that quickly.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195023398.
