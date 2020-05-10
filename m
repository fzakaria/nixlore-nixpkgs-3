From: "newskooler" <newskooler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Sun, 10 May 2020 18:10:40 +0000
Message-ID: <87094.c626366940@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-626366940
X-GitHub-Login: newskooler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me personally, thing start to get confusing from [here](https://github.com/NixOS/nixpkgs/blob/a2ea935cd56510af20b7b11325dab2a4d34236e8/doc/languages-frameworks/python.section.md#load-environment-from-nix-expression), onwards.

I manage to make `shell.nix` with the code provided and when I run `nix-shell` all works as expected. I am told this is how I can share environment and I can use in CI, so I get excited because that's exactly why I go through the nix learning curve. Great!

> We begin with importing the Nix Packages collections.

It would be nice if we can provide a link here - my understanding is that these package are a repo in GitHub, right? Then my understanding makes that small connection which is useful.

I think this

> import <nixpkgs> imports the <nixpkgs> function, {} calls it and the with statement brings all attributes of nixpkgs in the local scope. These attributes form the main package set.

Is a bit equivalent to doing `from some_python_package import *` correct? If so, it will be a good addition, because one of the downsides I find in the nix language is that imports like that make attributes hard to track down. It's something I learned about nix today from [this](https://medium.com/@MrJamesFisher/nix-by-example-a0063a1a4c55) article.

I really get confused on `mkShell` because I don't understand what this does and it's first place where it's introduced.

The other big blocker here in particular is that we just updated the `shell.nix` file to have a `mkShell` but we did not do anything with it. This is where I (personally) am stuck in the documentation, because it makes future part of it harder to follow.
Also, when I now `nix-shell` with this new updated `shell.nix` file, I get an error:
```
[nix-shell:~/projects/pytest3]$ nix-shell 
error: undefined variable 'black' at /home/some_user/projects/pytest3/shell.nix:11:5
(use '--show-trace' to show detailed location information)

[nix-shell:~/projects/pytest3]$ 
```
