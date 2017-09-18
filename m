From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Mon, 18 Sep 2017 11:34:59 +0000
Message-ID: <14318.c330193990@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-330193990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this work?
```nix
{services.xserver.desktopManager.gnome3.extraGSettingsOverrides = ''
  [org.gnome.desktop.input-sources]
  sources=[('xkb', 'cz+qwerty')]
  xkb-options=['compose:caps']
'';}
```
