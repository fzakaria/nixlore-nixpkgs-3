From: "skvl" <skvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Sun, 24 May 2020 11:00:50 +0000
Message-ID: <61539.c633213734@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-633213734
X-GitHub-Login: skvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- - - - -
**UPDATE** I believe that I have managed to enable everything from GUI.

I have turned on option "Lounch GNOME ..." in "Settings Manager / Session and Startup / Advanced":

![изображение](https://user-images.githubusercontent.com/20656851/82752750-efc66c80-9dc8-11ea-9492-c3b3314a8606.png)

- - - - -

Hello.

I don't feel to open new issue so ask a question here.

I'm using LightDM with XFCE4 on unstable channel. I have enabled the options for Gnome Keyring like this:
```
security.pam.services.lightdm.enableGnomeKeyring = true;
services.gnome3.gnome-keyring.enable = true;
programs.seahorse.enable = true;
```

But it runs without `ssh` and `pkcs11`:
```bash
$ ps aux | grep gnome
# /nix/store/iknzr9pz5nqiwmgzr6wfp0j3w3gqwd9q-gnome-keyring-3.36.0/bin/gnome-keyring-daemon --start --foreground --components=secrets
```

How to enable it?
