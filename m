From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update option-usages.nix expression to work with newer version of the module system.
Date: Sun, 09 Aug 2015 16:09:43 +0000
Message-ID: <9183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9183
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`option-usage.nix` file was made at the time of the old module system, this change make sure that we can use it again with the current module system.

This file is made to be used as follow:

```
$ nix-instantiate ./option-usage.nix --argstr testOption service.xserver.enable -A txtContent --eval
```

or

```
$ nix-build ./option-usage.nix --argstr testOption service.xserver.enable -A txt -o service.xserver.enable._txt
```

otther target exists such as, `dotContent`, `dot`, and `pdf`.  If you are looking for the option usage of multiple options, you can provide a list as argument.

```
$ nix-build ./option-usage.nix --arg testOptions \
      '["boot.loader.gummiboot.enable" "boot.loader.gummiboot.timeout"]' \
      -A txt -o gummiboot.list
```

Note, this script is slow as it has to evaluate all options of the system once per queried option.

This nix expression works by doing a first evaluation, which evaluates the result of every option.

Then, for each queried option, we evaluate the NixOS modules a second time, except that we replace the `config` argument of all the modules with the result of the original evaluation, except for the tested option which value is replaced by a `throw` statement which is caught by the `tryEval` evaluation of each option value.

We then compare the result of the evluation of the original module, with the result of the second evaluation, and consider that the new failures are caused by our mutation of the `config` argument.

Doing so returns all option results which are directly using the tested option result.

PS: In terms of speed, I was able to produce a dot file which contains all options in ~40 minutes.  Thus this method might be fine for one option at a time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9183
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
