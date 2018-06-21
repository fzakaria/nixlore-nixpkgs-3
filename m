From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Thu, 21 Jun 2018 04:48:01 +0000
Message-ID: <42291.c398974995@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398974995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the variable is introduced by the pam modules. I would try removing the `pam_gnome_keyring.so` references from [GDM module](https://github.com/NixOS/nixpkgs/blob/cac9f088103828f2c24c42d7e8ef3530d49b1eb4/nixos/modules/services/x11/display-managers/gdm.nix), and then adding 

```
security.pam.services.gdm.enableGnomeKeyring = true;
security.gdm-password.services.gdm.enableGnomeKeyring = true;
```

to the [gnome-keyring module](https://github.com/NixOS/nixpkgs/blob/cac9f088103828f2c24c42d7e8ef3530d49b1eb4/nixos/modules/services/desktops/gnome3/gnome-keyring.nix).

Then you could disable the PAM thing while other users could still rely on it.

Though in order for the PR to be merged, we would need it to be more generic (i.e. also work for lightdm and others).

Actually finding out how to make the smartcards work with GNOME Keyring might be easier.
