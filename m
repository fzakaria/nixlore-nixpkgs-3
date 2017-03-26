From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Sun, 26 Mar 2017 01:37:04 +0000
Message-ID: <24311.c289251774@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-289251774
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xekoukou Why should git ask for username/password in the terminal? More specifically, why should this behavior be different for git vs SSH?

All of my repos are set up for SSH keys, but I can confirm that `SSH_ASKPASS` is set to some version of `x11-ssh-askpass` under xmonad.

I was able to identify the [associated option](http://nixos.org/nixos/options.html#programs.ssh.askPassword) in a couple of minutes once I knew to look for SSH_ASKPASS.

I do not consider this a bug as you can configure the program used...

Some code-crawling (linked from the nixos.org options page) indicates that this value is the default, enabled and defaulting to the package noted above if xserver is enabled for the system. It appears to me to be blank if xserver is disabled, but I don't have a VM handy to confirm.
