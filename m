From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken
Date: Thu, 31 Mar 2016 14:16:54 +0000
Message-ID: <14341.c203958635@nixpkgs.nixlore.dev>
In-Reply-To: <14341@nixpkgs.nixlore.dev>
References: <14341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14341#issuecomment-203958635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't be that. The only difference between `buildPythonPackage` and `buildPythonApplication` is that in the latter `namePrefix` is empty, instead of showing e.g. `python3.5-`.

Anyway, what is done there with `youtube-dl` is wrong. All Python libraries (and that includes `/development/python-modules`) should go via `python-packages.nix`. Python applications should not go via `python-packages.nix`.

Now that still doesn't explain your issue. In fact, `youtube-dl` does work with `nix-shell`
Try `nix-shell -p pythonPackages.youtube-dl -I nixpkgs=. --run "youtube-dl"` or any other `pythonPackages` set, and with `-I nixpkgs=.` checked out at unstable.

Obviously you want to use it as an application in which case it should work when you install it in your profile like you showed you did. Apparently there is something wrong with the wrapper.

Let's try installing it in the profile. We begin with
`nix-env -iA nixos.pkgs.pythonPackages.youtube-dl -I nixpkgs=.`
Again, I am using `-I nixpkgs=.` to use your version of NixOS/Nixpkgs.
I get now the following:
```
nix-env -iA nixos.pythonPackages.youtube-dl -I nixpkgs=.
installing ‘youtube-dl-2016.02.13’
```
Before I test, there is one important thing to notice. The name of my package is different.
While you are using NixOS Unstable, the channel that `nix-env` uses is an older version!

Now, `youtube-dl` does function in combination with CPython 2.7
```
$ youtube-dl
Usage: .youtube-dl-wrapped [OPTIONS] URL [URL...]

.youtube-dl-wrapped: error: You must provide at least one URL.
Type youtube-dl --help to see a list of all options.
```
However,
```
$ nix-env -iA nixos.pypyPackages.youtube-dl -I nixpkgs=.
replacing old ‘youtube-dl-2016.02.13’
installing ‘youtube-dl-2016.02.13’
```
gives
```
$ youtube-dl
Traceback (most recent call last):
  File "/nix/store/fnrx71ax877dn68qjsggrrhn77wh9c32-youtube-dl-2016.02.13/bin/..youtube-dl-wrapped-wrapped", line 8, in <module>
    from youtube_dl import main
ImportError: No module named youtube_dl
```
Somehow the wrapper only fails with `pypy`.
