From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus activation still fails for user installed packages
Date: Sun, 05 Nov 2017 22:04:11 +0000
Message-ID: <27481.c342009611@nixpkgs.nixlore.dev>
In-Reply-To: <27481@nixpkgs.nixlore.dev>
References: <27481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27481#issuecomment-342009611
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you still having this issue? If so, would you mind trying out an experiment? If yes, then

1. Switch to a socket activated session dbus by adding `services.dbus.socketActivated = true;` to your system configuration.

2. Put

    ```
    XDG_DATA_DIRS DEFAULT=@{HOME}/.nix-profile/share:@{HOME}/.nix-profile/lib
    ```

    in `~/.pam_environment`.

3. Do a nixos-rebuild switch and relog your user.

My hope is that this will sort out the issue (or at least improve it). To restore the system just remove the `~/.pam_environment` file and NixOS option.

These steps come out from some [digging](https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-341860410) I did recently.
