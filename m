From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Mon, 15 Jun 2020 14:40:37 +0000
Message-ID: <73795.c644176739@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-644176739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee

> @jtojnar As far as I know, the NixOS module will only consider fonts that are installed in the system profile, not ones installed to per-user profiles through `users.users.<name?>.packages`. I might be wrong though, haven't checked that for a while.

You are correct. At least this is not a regression so I will not address it here.

> @jtojnar Ah, right. If the concern is that user provided fontconfig config files will be incompatible between versions

Yeah, that was the primary concern for this changeset. But here the issue is that in order to keep `fonts.fontconfig.includeUserConf` NixOS option working, we needed to remove `50-user.conf` from the package.

This will not be an issue on NixOS, where the `fontconfig` module reintroduces it, but on other systems, packages using `fontconfig` from Nixpkgs will no longer load `fonts.conf` in the profile.

> then would it be possible to include some `50-versioned-user.conf` in the package that contains something like
>
> ```
> <fontconfig>
>   <include ignore_missing="yes" prefix="xdg">fontconfig/2.13/conf.d</include>
>   <include ignore_missing="yes" prefix="xdg">fontconfig/2.13/fonts.conf</include>
> </fontconfig>
> ```
>
> ? I guess it would be a bit non-standard but perhaps it wouldn't break anything? Then HM could easily put the generated config there (as well).

We could do that but then we would not be able to disable it using `fonts.fontconfig.includeUserConf = false` as introduced in 1df1305a8a313120219e70ed1f50618b1047963d. Not sure if that would be much problem since the path would be only used by home-manager.

As an alternative, home-manager could set `FONTCONFIG_FILE` environment variable to point to its own `fonts.conf` as suggested above https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635434294.

At this point I am unsure which one would be preferable.

----

@NickHu

> Should we just merge this, and push any home-manager related compatibility tweaks to a further PR?

That is also an option that stakeholders would have to decide.
