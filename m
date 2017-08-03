From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Thu, 03 Aug 2017 20:08:33 +0000
Message-ID: <27873.c320076285@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-320076285
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record:
```
git bisect start

git bisect bad 740d76371e6c1c76bae4801fc5b736a796c1ebbe
740d76371e bad Merge commit 'ba68231273bea4cba01413fd2a0e56d68db9234c' into HEAD

git bisect good 2a48a62b9cfe99140bfa9d45fca960be848f87fe
2a48a62b9c good sensu: 0.29.0 -> 1.0.2

git bisect bad 4b14212914faac8a4d0dd3a6e0ff66cf4a1e1484
4b14212914 bad nixos/tests/keymap: use SLIM theme from nixos/tests/slim

git bisect bad ae26f291bcb6da0910fd3de47ff970e696f2c155
ae26f291bc bad systemd: 233 -> 234

git bisect bad 674c82739c1287da6f2446095f221d8da394788d
674c82739c bad Merge #26613: init and use dns-root-data

git bisect bad ea9af6e3bd6aaaf27524ccbe195980887532d67e
ea9af6e3bd bad Merge pull request #27336 from obsidiansystems/stdenv-setup-cleanup

git bisect bad ea9af6e3bd6aaaf27524ccbe195980887532d67e
ea9af6e3bd bad Merge pull request #27336 from obsidiansystems/stdenv-setup-cleanup

git bisect good a889454869e4f7d5ba6067ebcc0ba7fcd26e4417
a889454869 good Merge pull request #27284 from obsidiansystems/prop-lines

git bisect good a889454869e4f7d5ba6067ebcc0ba7fcd26e4417
a889454869 good Merge pull request #27284 from obsidiansystems/prop-lines

git bisect bad 273a4c1c78d9e0b3aa852f197ce9ecc0e63ce42b
273a4c1c78 bad stdenv-setup: Combine [[ .. ]] && [[ .. ]] into one [[ .. && .. ]]

git bisect bad 5d4efb2c816d2143f29cad8153faad1686557b2a
5d4efb2c81 bad stdenv-setup: Misc improvements as directed by ShellCheck

git bisect bad 8d76effc178747f0c8f456fe619c1b014736a6af
8d76effc17 bad stdenv-setup: Make the package accumulators associative arrays instead of strings
```
