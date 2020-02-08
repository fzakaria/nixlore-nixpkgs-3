From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sat, 08 Feb 2020 20:33:21 +0000
Message-ID: <79115.c583774173@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583774173
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quote relevant parts of https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-583773523:

>> As continuously explained in multiple places, including #79115, maintainability of the firefox expression is important to nixpkgs maintainers.
>
> Sure.
>
>> We'd like to be able to address firefox security updates promptly.
>
> Sure. Since those don't require any changes to the build process, I don't really see how removal of anything from `common.nix`, nor how the removal of mostly unrelated derivations from `packages.nix` helps.
>
>> This includes being able to test things,
>
> Sure. But by removing derivations you will be able to test _less_, not more. This makes absolutely no sense to me.
>
>> and maintaining high quality
>
> This does not mean anything unless you define "high quality" via RFC or something. I think a derivation supporting more build options is higher quality than the reverse.
>
>> and dropping unsupported stuff (which is what #79115 does).
>
> Which also does not make any sense. You don't even need to build that stuff. If you look at git-log you'll notice that those older derivations are getting broken from time to time and people that care about them fix them. Which is completely fine, IMHO. And adds near-zero maintenance cost to those editing the main firefox expression otherwise.
>
> But if you goal is to improve maintainability, and people really do complain about the current state of `common.nix` somewhere (for which, I remind you, you did not corroborate any links to evidence), all you needed to do is to _copy_ `common.nix` and simplify it so that it only works for the latest version of firefox or whatever. Which, let's be honest, would not simplify a lot (hence my "utterly senseless" appraisal of such changes). But it easy to do, and it would not break anything for anyone else.
>
>> Adding things that are hard/impossible to test and maintain, not documented and hardly understandable, with contributors hard to reach are a huge maintenance burden and risk.
>
> Like I noted above, I disagree, since the stated method does not actually bring you closer to any of your stated goals, but if you want a marginally simpler `common.nix` -- just copy the expression and never touch the old one again. Problem solved.

The end.
