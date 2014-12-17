From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bash autocomplete is too clever
Date: Wed, 17 Dec 2014 13:33:38 +0000
Message-ID: <5369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5369
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/commit/ee8e15fe76a235ae3583d4e8cb4bb370f28c5eae

> Hm, not sure this is a good idea. The auto-completion does not seem to work very well. For instance:
>
> ```
> $ mkdir "foo bar" "foo xyzzy"
> $ cd foo<TAB>
> =>
> $ cd foo\ 
> ```
>
> after which pressing `b<TAB>` does not complete to `foo bar`. With `enableCompletion = false`, it works fine.
>
> It's also annoying that completion tries to be too clever, e.g. `unzip foo<TAB>` will ignore `foo.cbz` (even though it's a zip file).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5369
