From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Fri, 26 Nov 2021 11:49:33 +0000
Message-ID: <24311.c979920820@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-979920820
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, my approach to preventing Git from trying to use `SSH_ASKPASS` is to prevent it from being set in the system-wide environment:

```
  environment.extraInit = ''
    # Do not want this in the environment. NixOS always sets it and does not
    # provide any option not to, so I must unset it myself via the
    # environment.extraInit option.
    unset -v SSH_ASKPASS
  '';
```

When you don't really want `SSH_ASKPASS`, this seems a little cleaner than defining `programs.ssh.askPassword = ""`, which allows `SSH_ASKPASS=""` to remain in the environment, which might be undesirable, as #25290 also mentions.

With NixOS 21.05, MATE Desktop, Emacs, and Magit, when attempting to push to an upstream git repo, I encountered the problem that `x11-ssh-askpass` would fail to even show its GUI window for some reason, leaving Magit silently waiting, leaving me mystified.  With the problematic `SSH_ASKPASS` no longer in my environment, Magit now asks for my git credentials in the Emacs minibuffer, as desired.
