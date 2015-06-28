From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim: can't easily benefit from `services.xserver.startGnuPGAgent`
Date: Sun, 28 Jun 2015 19:57:26 +0000
Message-ID: <8538.c116321435@nixpkgs.nixlore.dev>
In-Reply-To: <8538@nixpkgs.nixlore.dev>
References: <8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8538#issuecomment-116321435
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more digging, and here are my findings:

(1) `~/.xprofile` does indeed get executed by Slim on login just once. Great!
(2) Unfortunately, `gpg-connect-agent updatestartuptty /bye` (same as `echo UPDATESTARTUPTTY | gpg-connect-agent`) does not pick up the right tty because from inside `~/.xprofile`, the `tty` command returns `not a tty`.

I am assuming that `~/.xprofile` gets invoked too early --- I am not familiar with the intricacies of `tty`. 
On the other hand, I can probably just manually invoke `gpg-agent` as stated in `gpg-agent(1)`.
I am very curious though why running `tty` inside `~/.xprofile` results in `not a tty`.

To summarize my issue as stated in #5200 , basically I cannot use gpg-agent to access the SSH private key stored in my Yubikey in an X session with `services.xserver.startGnuPGAgent` because the `tty` field is not set properly, resulting in the pinentry box never showing up unless I invoke `gpg-connect-agent updatestartuptty /bye` in some terminal after I log in with Slim.
Sorry about the mouthful, but I think it bears repeating.

At this point I'm actually leaning toward not using `services.xserver.startGnuPGAgent` at all --- for one thing, I cannot customize the pinentry program to use `pinentry-tty` because it calls `gpg-agent` with `pinentry-gtk-2`, like this:

```
 > ps aux | grep gpg
l        16589  0.0  0.0 121960  2516 ?        Ss   12:10   0:00 /nix/store/9knqbd4bhg841y5q5xg76dc8ybp6kv7f-gnupg-2.0.27/bin/gpg-agent --enable-ssh-support --daemon --pinentry-program /nix/store/s3h0906y4qg2x6iq9h4vc9jjy37bajj0-pinentry-0.9.1/bin/pinentry-gtk-2 --write-env-file /home/l/.gpg-agent-info /nix/store/i4yzyjcxbj4l95vgp76wcjqjmdr28hcc-xsession /nix/store/i4yzyjcxbj4l95vgp76wcjqjmdr28hcc-xsession 'none + xmonad'
```

I am tempted to make our `startGnuPGAgent` less hard-coded, so that it actually relies on `~/.gnupg/gpg-agent.conf` for all settings as per the upstream guidelines, but (1) I do not know Nix expressions that well and (2) I'd rather just start the daemon myself manually for more control (I use a Yubikey for work and need a stabilized solution sooner than later).

If someone does end up refactoring `startGnuPGAgent`, please call it with just `gpg-agent --daemon` as suggested in `gpg-agent(1)`.
