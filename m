From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Which package provides file "foo"
Date: Sat, 15 Feb 2014 16:42:45 +0000
Message-ID: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to find out how to install `gitk`. I ran:

```
$ nix-env -qaP gitk
error: selector `gitk' matches no derivations
```

I then [searched for it in the nixpkgs repository](https://github.com/search?q=gitk+repo%3ANixOS%2Fnixpkgs&type=Repositories&ref=advsearch&l=) and found nothing.

I then realized that, actually, I already have it on my path:

```
$ gitk
gitk not supported, reinstall with config git = { guiSupport = true; } set
```

Fine, no problem. (Though I don't know where that error message comes from; I would have thought it would be in `nixpkgs` somewhere and so would have appeared in my github search.)

But I wouldn't have been able to figure this out had I not already had the `git` package installed.

Is there any general way to search for packages providing some file or program? E.g. do package definitions declare what programs they produce on compilation? Or can I search on Hydra for packages that produced such-and-such file?

Such a facility is provided by at least Ubuntu/Debian/yum, I believe.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1751
