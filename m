From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Mon, 12 Oct 2015 14:34:30 +0000
Message-ID: <10351.c147414633@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147414633
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti's suggestion to move `wrapGAppsHook` to `executableSystemDepends` actually shook things up and might give us a clue as to why it's being run twice:

It used to be run twice at the very end of the build, but now:

```
[..]
hicolorPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping app /nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4/bin/bewleksah
Wrapping app /nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4/bin/leksah
patching ELF executables and libraries in /nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4
/nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4/lib/ghc-7.10.2/leksah-0.15.1.4/libHSleksah-0.15.1.4-5cla3Pi2vpI29XeBHQZWta-ghc7.10.2.so
[..]
strip:/nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4/bin/bewleksah: File format not recognized
patching script interpreter paths in /nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4
Wrapping app /nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4/bin/bewleksah
Wrapping app /nix/store/i3j7iky4h96gwxjm1w2zplsfm2550fkz-leksah-0.15.1.4/bin/leksah
END OF BUILD LOG
```

@peti, those are not test deps, so moving to `executableSystemDepends` as suggested.
