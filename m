From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Thu, 16 Aug 2018 13:55:01 +0000
Message-ID: <45058.c413553829@nixpkgs.nixlore.dev>
In-Reply-To: <45058@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#issuecomment-413553829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should leave the linking of `/share` to individual DEs. There are a *lot* of applications that have data that doesn't get linked without it, and I suspect things will just be subtly broken if you don't have it.

Moving it up in the chain would make the future granularization harder as more bugs would be obscured until then. I think status quo is good enough for now.

> should we consider having the default for some of these modules be *not* enabled? That would mean that systems without X could get away with e.g. not having icons, which might shrink closures a bit. OTOH, then we would *definitely* need a release note, since some things might rely on it happening implicitly.

Hmm, 

```ShellSession
$ nix path-info -f . -S shared-mime-info
/nix/store/g89z1wlss6dnhcvajxmn36nbayql80rh-shared-mime-info-1.10	   48303016
$ nix path-info -f . -S desktop-file-utils
/nix/store/i6iglvwcq294nyam49h0q04aqzjzqf2c-desktop-file-utils-0.23	   39642584
```

But looks like it is mostly just `glibc`, `libxml2` and `glib`. Perhaps @vcunat can address this.

> For example, I noticed this because `/share/sddm` wasn't linked, causing it to not work properly. That means that if we take it out, anyone using sddm without a DE will be broken. Of course, the correct fix is for the sddm module to link it, but I don't want to do all those fixes here.

I would leave this as is and address this in further PR.

> This is the diff between the profiles - as you can see, a lot of stuff goes missing.
> ```
> diff --brief -r /nix/store/9mj6n7ggca7r6d82sdjvjpd4rl8c01m3-system-path /nix/store/1rfgr9cwxh7n535fqv8ldcmahpbj7v0j-system-path | grep "Only in" > missing.txt
> ```
> [missing.txt](https://github.com/NixOS/nixpkgs/files/2293839/missing.txt)

In my experience, most apps compile in the path. Only minority looks up their own data in `$XDG_DATA_DIRS`. I can recall quodlibet looking for translations in there because the Python package installation method they use does not support absolute installation paths.
