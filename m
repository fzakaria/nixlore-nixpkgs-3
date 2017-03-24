From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: languagetool: desn't work with language other than english.
Date: Fri, 24 Mar 2017 20:38:57 +0000
Message-ID: <21283.c289136981@nixpkgs.nixlore.dev>
In-Reply-To: <21283@nixpkgs.nixlore.dev>
References: <21283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21283#issuecomment-289136981
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan, i tried with `~/.config/nixpkgs.nix`:
```nix
{ #...
  myHunspell = hunspellWithDicts [
    hunspellDicts.en-gb-ise
    hunspellDicts.en-gb-ize
    hunspellDicts.en-us
    hunspellDicts.fr-any
    hunspellDicts.fr-moderne
  ];
}
```
```shell
nix-env -iA nixos.myHunspell
```
(after uninstalling everything for Hunspell), but still in Evolution i only see Hebrew (?).
