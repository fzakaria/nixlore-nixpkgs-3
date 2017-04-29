From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling x11-ssh-askpass while still using Xserver
Date: Sat, 29 Apr 2017 14:14:36 +0000
Message-ID: <25290.c298171503@nixpkgs.nixlore.dev>
In-Reply-To: <25290@nixpkgs.nixlore.dev>
References: <25290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25290#issuecomment-298171503
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You wrote this before:

> It is fallback when there is no terminal: https://github.com/openssh/openssh-portable/blob/V_7_5/readpass.c#L119
> 
> Actually, I too would prefer terminal input if there is a terminal available.
This means not only rejection to use $SSH_ASKPASS but also x11_ssh_askpass must be somehow passed to openssh as compile-time constant _PATH_SSH_ASKPASS_DEFAULT to ensure the fallback works in case of no terminal. I guess there will be opposition to make openssh dependent on xorg libs.

In what situation would SSH be launched without a terminal?

If SSH were to be used in an automated manner, then I suspect that the automater should decide how to setup the SSH ASK PASS, and set it explicitly, or pass a password in using standard methods of interactive automation.
