From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Sun, 28 Jun 2015 06:19:01 +0000
Message-ID: <5200.c116205862@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-116205862
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Slim as well and got bit by the "not reading ~/.profile" behavior.
I'm using gpg-agent with `services.xserver.startGnuPGAgent = true;` [1](http://lists.science.uu.nl/pipermail/nix-dev/2014-July/013686.html) because I need to use a Yubikey for SSH logins.
The magic one-liner command that gets everything working (after I log in to X) is:

```
gpg-connect-agent updatestartuptty /bye
```

.
See [2](https://www.gnupg.org/documentation/manuals/gnupg-devel/Agent-Options.html).
Without this line, the pinentry box never shows up in my X terminals when I invoke SSH to login to a box with my Yubikey.
Here is a section of the gpg document explaining the need for this:

> Note: in case the gpg-agent receives a signature request, the user might need to
> be prompted for a passphrase, which is necessary for decrypting the stored key.
> Since the ssh-agent protocol does not contain a mechanism for telling the agent
> on which display/terminal it is running, gpg-agent's ssh-support will use the
> TTY or X display where gpg-agent has been started.

I've looked at verbose outputs of `ssh` when trying to connect to the remote server with my Yubikey and indeed that server asks for a "signature request" --- because without that `gpg-connect-agent` command, it fails right after this point (ssh output):

```
debug3: sign_and_send_pubkey: RSA SHA256:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

.
Now, I'd like to read `~/.profile` one time (when I log in) to execute the command above, but as discussed in the previous comments, Slim never executes `/bin/sh` as a login shell, so this is a bit annoying.
I do like Slim, and this is an upstream quirk, but still, I thought it was worth repeating here to break the myth that `~/.profile` is always read because it is a "standard" location.

For my problem, I could just scrap `startGnuPGAgent` and invoke gpg-agent manually in my config somewhere, but as I'm using SLiM there is no easy way to say "run this one time on login" --- because it does not read ~/.profile (I mean, sure, I could write a hack around it, but I feel like it's a natural thing for the 'login shell' feature of shells).
I've tried using /etc/profile (which is indeed run on login), but the problem is I need to call `gpg-connect-agent` much later.
I've also tried using `services.xserver.displayManager.sessionCommands` but it also did not work.
