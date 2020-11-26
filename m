From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Thu, 26 Nov 2020 07:35:18 +0000
Message-ID: <35464.c734128262@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734128262
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What the heck is "pinentry" anyway?

The pinentry is a program that prompts for the passphrase needed to decrypt your private key. There's more than one: pinentry-curses uses ncurses to draw the prompt in the terminal, pinentry-gtk and pinentry-qt are graphical and open a window, pinentry-gnome is for gnome, etc.

> Has anyone figured a solution to this problem? 

As I said, gpg2 requires an agent to handle the keys, which in turns uses pinentry to ask for passphrases when necessary.
You can either use NixOS (or home-manager) to manage the agent *or* do it manually, but you have to make sure the agent knows the path to the pinentry binary.

If you start the agent manually you can add `--pinentry-program=/run/current-system/sw/bin/pinentry-whatever`. Or you can add the same option to `$GPG_HOME/gpg-agent.conf`

> Is gpg-agent entirely broken in nixpkgs?

No
