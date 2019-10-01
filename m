From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 12:55:27 +0000
Message-ID: <69399.c537023017@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537023017
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the following in an overlay to give light-locker debug info
```nix
lightlocker = self.enableDebugging (super.lightlocker.overrideAttrs(old: rec {
  src = self.fetchFromGitHub {
    owner = "the-cavalry";
    repo = "light-locker";
    rev = "7587b53954a4d1c41a76d178d5e11ebb59eba922";
    sha256 = "1j1d7bf1s2rv2sgwyvjs5y1mgyyvavk3ixrbldnzghgg0iv4xhcb";
  };

  postFixup = ''
    substituteInPlace $out/etc/xdg/autostart/light-locker.desktop \
      --replace "Exec=light-locker" "Exec=systemd-cat light-locker --debug"
  '';
}));
```
