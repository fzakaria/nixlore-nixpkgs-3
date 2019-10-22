From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On NixOS 19.09, users cannot log into gnome wayland session via GDM if user shell is zsh
Date: Tue, 22 Oct 2019 16:53:17 +0000
Message-ID: <71688.c545055307@nixpkgs.nixlore.dev>
In-Reply-To: <71688@nixpkgs.nixlore.dev>
References: <71688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71688#issuecomment-545055307
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce this by setting the user shell to `zsh` without turning on `programs.zsh.enable`.

On wayland gnome-session sources the entire environment via a login shell, but only does this if it can find the shell in `/etc/shells`, which `programs.zsh.enable` is responsible for.
