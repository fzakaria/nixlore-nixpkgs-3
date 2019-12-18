From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeDesktopItem: add desktop file validation
Date: Wed, 18 Dec 2019 10:07:06 +0000
Message-ID: <75729.c566964774@nixpkgs.nixlore.dev>
In-Reply-To: <75729@nixpkgs.nixlore.dev>
References: <75729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75729#issuecomment-566964774
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could modify the makeDesktopItem() using desktop-file-edit , ie in soulseekqt derivation:
```
desktop-file-edit \
--set-key Exec --set-value $binary \
--set-key Comment --set-value "${meta.description}" \
--set-key Categories --set-value Network default.desktop 
```
that way, according to documentation, you won't need to rerun validation.
and a most-wanted , and desktop-file-validate doesn't provides that, is to check if Exec value is valid.
(as in #75819 or #45347). On Arch for example, they use https://github.com/AndyCrowd/fbrokendesktop/blob/master/fbrokendesktop . It would avoid also #68035 if the validation/patching was systematic.

 you can also enforce mode with --mode , avoid some desktop files like firefox ,0ad or xterm one to be executable ... 

We can unify how desktop files are handles in nixpkgs, desktop-file-utils is often used in nativeBuildInputs of gnome application.

An other case in usage of desktop file directly in nixpkgs, for example openra : 
```
    substitute ${./openra-mod.desktop} $(mkdirp $out/share/applications)/${pname}.desktop \
      --subst-var-by name ${escapeShellArg mod.name} \
      --subst-var-by title ${escapeShellArg mod.title} \
      --subst-var-by description ${escapeShellArg mod.description}
```

This use the same idea as in soulseekqt, fill the blank with meta properties. This could be an automatic feature with a proper .desktop.in extention. 

cc @tilpner : we could offer such desktop mecanism as soulseekqt in appimageTools since all users of desktop software appimage need it and use often ugly method to fix that issue.
