From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: languagetool: desn't work with language other than english.
Date: Fri, 24 Mar 2017 19:43:51 +0000
Message-ID: <21283.c289125267@nixpkgs.nixlore.dev>
In-Reply-To: <21283@nixpkgs.nixlore.dev>
References: <21283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21283#issuecomment-289125267
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov this looks similar to an issue I had when setting up hunspell to be used as spellchecker in emacs. Initially I installed hunspell and dictionaries by referencing package names directly like you did but that would give me an installation where the dictionaries were not included in hunspell's search path. What worked for me was instead using [hunspellWithDicts](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L7884) From shell you should be able to use it as follows:
```
$ nix-instantiate -E 'with import <nixpkgs> { }; hunspellWithDicts [ hunspellDicts.en-gb-ise ]'
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/9ha2k5wpz8a5akl4py1836mbyk85fj7b-hunspell-with-dicts-1.3.3.drv
$ nix-env -i /nix/store/9ha2k5wpz8a5akl4py1836mbyk85fj7b-hunspell-with-dicts-1.3.3.drv
```
That should give you hunspell which has all the extra dictionaries included in the search path by default.
Not sure but you may also need to first uninstall the currently installed hunspell and dictionaries. For installing via `~/.config/nixpkgs.nix` you can add:
```
myhunspell = hunspellWithDicts [ hunspellDicts.en-gb-ise ];
```
within `packageOverrides` section and then reference `myhunspell` within your package set.
Also not sure about Evolution but I found it easiest to set a default dictionary with an environment variable like so:
```
export DICTIONARY=en_GB-ise
```
HTH.
