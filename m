From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 12:30:33 +0000
Message-ID: <86459.c622946398@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-622946398
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please answer:
> 
> > Regarding the initial motivation for this PR:
> > > Previous implementation installed all selected fonts under the same store path and created a new store path for each different selection of fonts. Therefore, when making changes to fonts argument, a new path containing all the selected fonts was created. This causes unnecessary re-building of fonts and disk space usage.
> > 
> > 
> > I'm just curios, are you sharing these nerdfonts derivations between machines and selecting different but exclusive fonts between each of these machines? When I think about it, I don't even see the symlinkJoin implementation making a big difference for the average user. I mean if you just add a nerdfonts.override derivation in your fonts.fonts and leave it there..
> 
> ?

I'm not sure I understood the question, but I'll try to answer: On my machine, I might add/remove fonts when I need or don't need something. It might be related to development that I try different fonts or I might just want to experiment with different styles in my desktop environment, some applications or text editors. If I had, for instance, Noto Nerdfont (889 MB) installed and then I add some other font (e.g., Iosevka), I would get a new store path which has Noto again, so I'd have 889MB in my store twice. If I don't have the source for Noto anymore in store, nix would also need to download Noto zip again, causing a lot of unnecessary bandwidth usage.

I could, of course, create overridden derivation separately for each font, like:
```
fonts = [
    ...
    (nerdfonts.override {fonts = ["Noto"];})
    (nerdfonts.override {fonts = ["Iosevka"];})
    ...
];
```

Then, they can be added and removed independently. So, it is possible to avoid the problem if one knows how.

Another possible (not sure about this) small point (definitely not the main point) is that if I had:

```
fonts = [
    ...
    (nerdfonts.override {fonts = ["Noto", "Iosevka"];})
    (nerdfonts.override {fonts = ["Iosevka"];})
    ...
];
```

There would be conflicts because these derivations have different files with the same name for Iosevka (the files have identical content obviously). With this PR, the files are symlinks pointing to the exact same file, so nix can solve that trivially (I'd expect that nix is smart and wouldn't complain about conflicts in that case, but I have no idea if it is so). Anyway, this was more of a side thought, I don't really know how it works in nix.

I don't think this PR makes a big difference in most cases, but I think it doesn't cause any problems and in some cases it can help a little bit or even a lot. I was working on this originally before I noticed that you had already done the main effort of making it possible to install individual fonts without needing to download the full repository. I was doing the same thing, but slightly differently, so I then thought I could make a PR of this small difference that I had in my approach.
