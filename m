From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize input method management
Date: Thu, 26 Nov 2015 02:28:46 +0000
Message-ID: <11138.c159784765@nixpkgs.nixlore.dev>
In-Reply-To: <11138@nixpkgs.nixlore.dev>
References: <11138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11138#issuecomment-159784765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, about the pkgs hierarchy, I think the current one that fcitx using is good enough.
the `engines` are anthy,  mozc, etc. , be used by both fcitx and ibus (`frameworks`) through
`fcitx-anthy`, `ibus-anthy`, etc. (`plugins`).

How about move the plugins for ibus into the ibus folder?

```
inputmethods/
├── anthy
│   └── default.nix
├── fcitx
│   ├── default.nix
│   ├── fcitx-anthy.nix
│   └── fcitx-qt5.nix
├── ibus
│   ├── default.nix
│   ├── ibus-anthy.nix
│   └── ibus-table.nix
└── mozc
    └── default.nix
```
