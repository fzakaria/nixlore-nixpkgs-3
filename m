From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Fri, 19 Jul 2019 12:59:34 +0000
Message-ID: <62421.c513219282@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-513219282
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `systemd` seems to be `platforms = platforms.linux;` - and curently a dependency of GTK, ATK. So a catch for GTK apps on `macOS`: https://github.com/NixOS/nixpkgs/pull/63643#discussion_r302865702 summed in quote.

For Nix it seems to be a bummer that `systemd` seems not be able to be split & maintained splitted.
They saying it is "modular", it is obvious that it is very complicated now. Anyway I went and pocked a bit if someone has any results on splitting it. Seems no-one maintains splitted `systemd`:
  - Repology stats on `systemd-*`: https://repology.org/projects/?search=systemd
  - Previous Fedora package split: https://fedoraproject.org/wiki/Changes/systemd_package_split (& they seem not to maintain the split now)
  - Openembedded trying to split: https://patchwork.openembedded.org/patch/88007/

2. So the solution untying D-Bus (real name of project `libdbus`) dependency on `systemd` on nonLinux seems to be a best solution. Seems like macOS supports `libdbus`.
