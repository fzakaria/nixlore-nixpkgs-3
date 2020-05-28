From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Thu, 28 May 2020 16:22:03 +0000
Message-ID: <73795.c635451810@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635451810
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think there is a regression with the patches in this PR; now system-installed fonts are no longer properly found (they were before).

I've made a Docker image `nickhu/nix-fontconfig-update` to test (it's currently uploading, might take a while to be available).Dockerfile for the impatient
```dockerfile
FROM archlinux
RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm base-devel git && \
    useradd -m user && \
    echo "user ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/user

RUN pacman -S --noconfirm xorg xterm ttf-dejavu

# install Arch's gtk2fontsel
RUN pacman -S --noconfirm gtk2fontsel

USER user

# # install yay
# RUN cd /tmp && \
#     git clone https://aur.archlinux.org/yay-bin.git && \
#     cd yay-bin && \
#     makepkg -si --noconfirm

# install nix
RUN curl -L https://nixos.org/nix/install | sh

# install Nix's gtk2fontsel
RUN USER=user . ~/.nix-profile/etc/profile.d/nix.sh && \
    nix-env -iA nixpkgs.gtk2fontsel

# setup cachix
RUN USER=user . ~/.nix-profile/etc/profile.d/nix.sh && \
    nix-env -iA cachix -f https://cachix.org/api/v1/install && \
    cachix use nickhu

# install Nix's gtk2fontsel built from PR 73795
RUN cd /tmp && \
    curl -L https://github.com/NixOS/nixpkgs/archive/9396f5b8d6f276a2a93b31139598b692434cb656.tar.gz | tar xz

RUN USER=user . ~/.nix-profile/etc/profile.d/nix.sh && \
    nix-env -f /tmp/nixpkgs-9396f5b8d6f276a2a93b31139598b692434cb656 -iA gtk2fontsel
```
It's basically the archlinux base image, with nix (single-user mode) and gtk2fontsel installed three times:
* via Arch's repos
* via whatever you get from `nix-env -iA nixpkgs.gtk2fontsel` (i.e. nixpkgs aside from this PR)
* via `nix-env -f /path/to/this/checkout -iA gtk2fontsel` (i.e. nixpkgs at commit 9396f5b8d6f276a2a93b31139598b692434cb656 - your latest commit on this PR @jtojnar)
  + I've also pushed this build to cachix under `nickhu`

You can run X11 apps inside Docker via `nix-shell -p x11docker`.

Running the system's version of gtk2fontsel (`x11docker nickhu/nix-fontconfig-update gtk2fontsel`) produces no errors and gives:
![image](https://user-images.githubusercontent.com/450276/83166561-03ded680-a107-11ea-89a7-12dbcca5e24a.png)

Running the standard version in nixpkgs (`x11docker nickhu/nix-fontconfig-update /nix/store/wxhrj2cmzmag3rc43kr4b66g51q7zxl0-gtk2fontsel-0.1/bin/gtk2fontsel`) produces a slew of errors arising from fontconfig version incompatibility, but shows all the fonts:
```
(process:117): Gtk-WARNING **: 17:18:50.872: Locale not supported by C library.
	Using the fallback 'C' locale.
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
```
![image](https://user-images.githubusercontent.com/450276/83166802-55876100-a107-11ea-83b5-920ed514cd95.png)

Running the version based off this PR (`x11docker nickhu/nix-fontconfig-update /nix/store/s1h0hmd5i2bpfv7hglpkdvczpnza5bjk-gtk2fontsel-0.1/bin/gtk2fontsel`) produces an error about locales and gives:
```
(process:117): Gtk-WARNING **: 17:17:29.325: Locale not supported by C library.
	Using the fallback 'C' locale.
```
![image](https://user-images.githubusercontent.com/450276/83166710-37b9fc00-a107-11ea-946b-7aaf30071aca.png)
