From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Tue, 27 May 2025 20:12:54 +0000
Message-ID: <47173.c2913896913@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-2913896913
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a suggestion that may contribute towards solving this issue, but I want to know if there are any potential issues before I make the pull request:
> 
> It seems to me that the `/share/xsessions` and/or `/share/wayland-sessions` paths should be included in pathsToLink if a graphical session is enabled. Fortunately, [we have a module that sets defaults and other ancillary things up, should a display manager or xserver be enabled in the user's configuration.](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/graphical-desktop.nix)
> 
> Would it be productive to put `environment.pathsToLink = [ "/share/xsessions" "/share/wayland-sessions" ]` inside of that as one of the default options to this end? Would it cause any unforeseen problems that I am not anticipating? At the very least, it would make it unnecessary for DEs/WMs themselves to link in these paths themselves, so I think this would be a good place to start.

I made a PR for it now, as I just stumbled upon this issue as well. I'm unsure if this causes any issues, but I don't think it should? https://github.com/NixOS/nixpkgs/pull/411518
