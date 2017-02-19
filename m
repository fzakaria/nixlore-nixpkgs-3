From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_haskellPackages.monky_doesn=E2=80=99t_work?=
Date: Sun, 19 Feb 2017 22:35:58 +0000
Message-ID: <22721.c280955516@nixpkgs.nixlore.dev>
In-Reply-To: <22721@nixpkgs.nixlore.dev>
References: <22721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22721#issuecomment-280955516
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want something potentially cleaner for now, this works:

```nix
    (lib.overrideDerivation (haskellPackages.ghcWithPackages (hs: [ hs.monky ])) (oldAttrs: {
      postBuild = oldAttrs.postBuild + ''
        . ${makeWrapper}/nix-support/setup-hook
        mv $out/bin $out/libexec
        mkdir -p $out/bin
        ln -s $out/libexec/monky $out/bin/
        wrapProgram $out/libexec/monky --prefix PATH : "$out/libexec"
      '';
    }))
```
