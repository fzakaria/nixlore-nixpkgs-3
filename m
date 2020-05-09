From: "newskooler" <newskooler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Sat, 09 May 2020 20:31:10 +0000
Message-ID: <87094.c626231555@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-626231555
X-GitHub-Login: newskooler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the really basic workflow of "just get a python shell session with an interpreter and some modules available", try the shell section:
> 
> https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#temporary-python-environment-with-nix-shell
> 
> The manual is letting you know that you could, if you wanted to, create an environment in a file at that location and refer to it for re-use later on, but when getting started it probably makes sense to just use the shell for ad-hoc sessions.

I managed to load via `nix-shell` and through a `shell.nix` file. Admittedly I don't understand all that's happening on the background, but it's a start.

If I may make a suggestion as a new user who is 100% dependent on the documentation.

Taking python as a popular example, it would be nice if there is a part in the documentation, similar to a tutorial, which are a copy/past follow through. Reproducible (just like nix) and with clear deliverable at the end.

For example [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#load-environment-from-nix-expression) I can create a `shell.nix` and run `nix-shell`, but then it's not clear what `mkShell` does. Note that `mkShell` is mentioned for the first time at this place. 
So I cannot really follow along and have a clear deliverable at the end which when I achieve I can feel I have understood. It just shows me what's possible, even though it's not lear what that thing actually is and why it's useful. This brings a lot of confusion to a newbie in `nix`.
