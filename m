From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 10:13:51 +0000
Message-ID: <12962.c193191880@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193191880
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you're getting the melpa magit, but the magit-popup out of pkgs/applications/editors/emacs-modes/magit/default.nix

No, that's not what is happening. It looks more like the generated MELPA package set is inconsistent. Magit pulls in the following dependencies:

```
$ nix-shell -p "emacsWithPackages (p: with p.melpaPackages; [magit])" --run "emacs -Q"
these derivations will be built:
  /nix/store/0si6w80rlj9xxcgcf1h5a9xbaaj690l2-emacs-cl-lib-0.5.drv
  /nix/store/4kbc7s8fni1ddzh88a1i0mr8q9sg5b33-emacs-dash-2.12.1.drv
  /nix/store/xxqdsw48kqx46p5wb7nfdvh125k968qj-emacs-async-1.6.drv
  /nix/store/nyap09d8y1ixwrm8dvsaiyvzva3nyxgc-emacs-with-editor-2.3.1.drv
  /nix/store/9wkxhv54rslk0a7brxkj4j2spj1658dn-emacs-git-commit-2.3.1.drv
  /nix/store/jcz53d4qf2jwaf3mjq86cz391f558x3q-emacs-magit-popup-2.3.1.drv
  /nix/store/7cvx5vn60x1803bgm6nlknkqwysh8i89-emacs-magit-20160219.1702.drv
  /nix/store/zx9r6p3k851sclhzlcmrkib6j41hz8xh-emacs-with-packages-24.5.drv
[...]
```

So clearly there is a separate package `magit-popup-2.3.1` somewhere, but it's not in `pkgs/applications/editors/emacs-modes/magit`.
