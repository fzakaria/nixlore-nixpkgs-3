From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Thu, 29 Apr 2021 02:37:05 +0000
Message-ID: <68518.c828902967@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-828902967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it stresses me to see that this is still not solved. we have rules, but prs following the rules are rejected because the rules are no good

I would say that for now we should just follow the rules, even if suboptimal. Rejecting PRs because they follow rules we do not like is terrible for the submitter.

> there are arguments against unstable in pname (nix-env breakes)

`nix-env` does not care whether unstable tag is at the end of `pname` or at the beginning of `version`, it takes the resulting name and runs `parseDrvName` on it.

The argument, then, is that putting it in `version` is wrong because `pname` and `version` attributes will no longer match `parseDrvName name`.

And since `nix-env` uses `parseDrvName`, even if we moved the tag to `version`, Repology would still not be able to make use of it. I opened https://github.com/NixOS/nix/pull/4463 to make `nix-env` aware of the widely used convention of separate `pname` and `version` attributes but it has not been well received by the powers that be.

> if unstable is better a prefix or suffx to version might be subjective, so we might just vote what feels better if we don't find objective arguments...

The alternative of moving the tag to the end of version as described in <https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-712541325> makes a trade-offs that need to be carefully considered. It would be okay for both `parseDrvName` and clarity. Disadvantage would be that nix-env would not update from unstable version to stable after stabilization because year would be almost certainly greater than whatever stable major version. But that is an issue with the current rule as well – even worse, actually, since `nix-env` will consider them two different packages and will not update even with `--always` (which should [IMO](https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-711035515) be the default).

> because YYYY-MM-DD is clearly not an official release (is there a case where it is? https://calver.org/ uses dots)

There are a few. Feel free to grep nixpkgs.

------

> And, thinking about the repology issue, unstable in pname is treated as pname, so that 'blob-unstable' is different from 'blob'.

Repology can [filter that out](https://github.com/repology/repology-rules/blob/d42d6be24fbf17192726ced0fbbcd069046d5e48/100.prefix-suffix.yaml#L73) but yeah, it is not ideal.

> > if unstable is better a prefix or suffx to version might be subjective, so we might just vote what feels better if we don't find objective arguments...
>
> Prefix is better. It is an important information, and putting it before the version numbering makes it clear.

I would say `version` is short enough that it will be clear either way. Putting it after has benefit of attributes being consistent with `parseDrvName`.

> > maybe we can remove unstable alltogether because YYYY-MM-DD is clearly not an official release (is there a case where it is? [calver.org](https://calver.org/) uses dots)
>
> youtube-dl uses dots too, but I think we can't blindly suppose no one will write its releases that way. Putting `unstable-YYYY-MM-DD` makes it unambiguous.

Yeah, there are several such packages in nixpkgs.

> > anyone want to bring this forward?
>
> I am merely converting everything I am touching to that format, and applying some manual cleanups

I would say any changes until we decide on the rule are premature.

> > So one step forward would be to create an RFC that suggests to use `version = "unstable-YYYY-MM-DD";` and see if it will be accepted. Add a conclusion from all the discussions here.
>
> My main concern here is about the `parseDrvName` issue. The way they are written now, `version` can't include `unstable` on it.

That is Eelco’s concern as well and he is very adamant about it.

> I would like it. What can I do?

The first step would probably be formulating why are the current rules not good enough. Then we can compile list of alternatives and compare them against the criteria. It would be especially useful to look at what other distros do. IIRC, Arch did something like `$lastStableVersion-git+$commitHash` which would solve the `parseDrvName` issue and upgrades between stable and temporarily unstable versions – but not upgrades between unstable versions without `--always` since commit hashes are not monotonous.
