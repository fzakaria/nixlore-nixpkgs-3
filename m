From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Fri, 31 Dec 2021 11:10:47 +0000
Message-ID: <41426.c1003347785@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-1003347785
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I do not have a fully blank window, but 'only':
- the problem described in #96255 (e. g. akregator not being able to show the content of emails)
- and kmail not showing any mail bodies (e. g. sender, receiver, attachments, etc. are displayed correctly, but the body itself stays empty)

Additionally, I experienced it in the same way as @vs49688, after switching from X to wayland (things work fine on X but are broken on wayland).

-------

Today I was able to narrow it down to one specific env variable:

- inside my terminal, the env variable `NIX_PROFILES` is set:
```terminal
$ echo $NIX_PROFILES
/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/florian /home/florian/.nix-profile /var/lib/flatpak/exports /home/florian/.local/share/flatpak/exports
```
- starting via krunner (or the application menu or autostart), does not have that variable set. I tested that via `notify-desktop` (enter the following command into krunner or the start menu): `notify-desktop "nix profiles variable" "$(echo $NIX_PROFILES)"`

I suspect the root cause my be the same as in https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-876212507 (e. g. wayland not picking up certain files defining env variables), therefore the workaround mentioned in the comment should work for this problem too (I'll try to find the time for testing it and put my result here).
