From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice depends on kdelibs by default.
Date: Thu, 03 Mar 2016 17:26:00 +0000
Message-ID: <13651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13651
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a bit too intrusive dependency for people who doesn't use KDE (I use XFCE, for example) and they don't want whole `kdelibs` (which also pulls a long tail of dependencies into my environment) just for so called "KDE integration" in Libreoffice which is actually useless here.

But it might be good to implement something like this into `libreoffice` or any other package expression which deserves it:

``` py
# pseudocode, it might be too shameful to post my poorly written nix code, while I'm still learning it
if ( services.xserver.kde.enabled == true ) {
  buildInputs =+ [ kdelibs ];
  confgureFlags =+ [ "--enable-kde4" ];
} else {
  configureFlags =+ [ "--disable-kde4" ];
}
```

That can be opened as second issue (for general talk about configuration-aware dependencies) if you wish.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13651
