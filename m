From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Fri, 07 Aug 2020 18:59:51 +0000
Message-ID: <61539.c670663206@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-670663206
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skvl The configuration where you enable the pam module for lightdm shouldn't be needed on stable or unstable. Just thought I should mention this. 

The reason you don't have those components starting in XFCE is because the following xdg-autostarts in gnome-keyring:
```
gnome-keyring-pkcs11.desktop gnome-keyring-secrets.desktop  gnome-keyring-ssh.desktop
```

have an `OnlyShowIn` key like:
```
OnlyShowIn=GNOME;Unity;MATE;
```

This means that they will only be started under those desktop environments.
The module in NixOS starts in a way that only supports those desktop environments, at least in a straightforward manner. However, as suggested by @lbkvu, the home-manager module creates a systemd service manually, so it doesn't rely on the autostart at all. This is actually a better way, but in nixpkgs we prefer to use what is used upstream.

---

@lbkvu 

> You can use Home Manager with the following code
https://github.com/gmarmstrong/dotfiles/blob/a159e3574dbd1b8c8431a3f0de151fec93a40516/nixpkgs/home.nix#L197

This actually is supported in the module in home-manager directly, and I can see you are using this https://github.com/gmarmstrong/dotfiles/blob/a159e3574dbd1b8c8431a3f0de151fec93a40516/nixpkgs/home.nix#L170. For reference, this is how home-manager starts the keyring https://github.com/rycee/home-manager/blob/master/modules/services/gnome-keyring.nix#L36 (so I'd think you'd spawn an extra process). Why did you need to do this?
