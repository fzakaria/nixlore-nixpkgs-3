From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Preserve generation inputs
Date: Thu, 18 Feb 2016 19:20:01 +0000
Message-ID: <3646.c185872584@nixpkgs.nixlore.dev>
In-Reply-To: <3646@nixpkgs.nixlore.dev>
References: <3646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3646#issuecomment-185872584
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another use-case that's better explained by a story:

One time I was configuring a new machine and `/etc/nixos/*` would change quite a lot. At one point I rebooted and noticed that the X last generation wouldn't work. I found a derivation that worked but couldn't remember what had changed in `/etc/nixos/*` so I was stuck with a broken configuration.nix and wasn't able to restore the one from the working generation.

After that I started checking out every change into git but it would have been nice to have a backup. A derivation from `/etc/nixos` would probably be enough.
