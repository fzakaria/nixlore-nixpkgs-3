From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sun, 21 Jan 2018 12:32:14 +0000
Message-ID: <33219.c359244937@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359244937
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tiramiseb The [`xsession` script](https://github.com/NixOS/nixpkgs/blob/94276da9e98691be7d083b06301c3e434ba2cfa4/nixos/modules/services/x11/display-managers/default.nix#L31-L178), used by (I think) all display managers, is run by Bash and includes the line [`. /etc/profile`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L62). The `/etc/profile` file, in turn, includes [`. ${config.system.build.setEnvironment}`](https://github.com/NixOS/nixpkgs/blob/94276da9e98691be7d083b06301c3e434ba2cfa4/nixos/modules/programs/bash/bash.nix#L129). As far as I know this is where the initial environment variables originate for graphical sessions.

If you look for `__ETC_PROFILE_DONE` in your environment then I think you should find `__ETC_PROFILE_DONE=1`, if not, well then I'm not certain what's going on 🙂

Looking at the bash module code I think it also is a bit wrong in that the `. ${config.system.build.setEnvironment}` line is set in `shellInit` while I believe it should be set in `loginShellInit`. But both of these options end up in `/etc/profile`, which is only sourced by login Bash shells so the effect is not as severe as in Zsh.
