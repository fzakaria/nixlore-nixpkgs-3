From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim: can't easily benefit from `services.xserver.startGnuPGAgent`
Date: Sun, 28 Jun 2015 20:50:18 +0000
Message-ID: <8538.c116333221@nixpkgs.nixlore.dev>
In-Reply-To: <8538@nixpkgs.nixlore.dev>
References: <8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8538#issuecomment-116333221
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, I just read `gpg-agent(1)` and in there there's this text:

```
--daemon [command line]
    Start the gpg-agent as a daemon; that is, detach it from the console and run it
    in the background. Because gpg-agent prints out important informa‐ tion
    required for further use, a common way of invoking gpg-agent is: eval
    $(gpg-agent --daemon) to setup the environment variables. The option
    --write-env-file is another way commonly used to do this. Yet another way
    is creating a new process as a child of gpg-agent: gpg-agent --daemon /bin/sh.
    This way you get a new shell with the environment setup properly; if you exit
    from this shell, gpg-agent terminates as well.
```

.
If you look at what I pasted in my comment above, we actually call xsession with an argument to itself:

```
/nix/store/9knqbd4bhg841y5q5xg76dc8ybp6kv7f-gnupg-2.0.27/bin/gpg-agent ... /nix/store/i4yzyjcxbj4l95vgp76wcjqjmdr28hcc-xsession /nix/store/i4yzyjcxbj4l95vgp76wcjqjmdr28hcc-xsession 'none + xmonad'
```

.
If I look into the file `/nix/store/i4yzyjcxbj4l95vgp76wcjqjmdr28hcc-xsession`, it is just a `/bin/sh` script.
That script has this part in it:

```
if test -z "$SSH_AUTH_SOCK"; then
    # Restart this script as a child of the GnuPG agent.
    exec "/nix/store/9knqbd4bhg841y5q5xg76dc8ybp6kv7f-gnupg-2.0.27/bin/gpg-agent"                         \
      --enable-ssh-support --daemon                             \
      --pinentry-program "/nix/store/s3h0906y4qg2x6iq9h4vc9jjy37bajj0-pinentry-0.9.1/bin/pinentry-gtk-2"  \
      --write-env-file "$HOME/.gpg-agent-info"                  \
      "$0" "$sessionType"
fi
```

.
I believe this is a bug.
We are executing `gpg-agent` with "$0" and "$sessionType", but somewhere along the way we end up calling `xsession` with an argument to itself.
This probably has something to do with the "crazy apply magic" you stated above.
FWIW, `gpg-agent` called this way correctly exits if I do `CTRL-ALT-BackSpace`, but still, it's weird and confusing.

I'm using gnupg 2.0.27.
