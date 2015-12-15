From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Tue, 15 Dec 2015 03:01:32 +0000
Message-ID: <5071.c164629511@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-164629511
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auntieNeo Do you have an example of what you mean by "Display Manager + Window Manager + Desktop Manager + Wayland Compositor" multiplicity? Aren't the window manager and desktop manager kind of subsumed/tied into the compositor on Wayland?

One thing that might be cool to get working is GDM 3.16 with the default Wayland backend, not a desktop but at least something would be Wayland. Haven't really looked into it but there seems to be some work done [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fdesktops%2Fgnome-3%2F3.18%2Fcore%2Fgdm%2F3.16-wip%2Fdefault.nix) (@lethalman do you know how much is working with that?)

I know that other distros (like recent Fedora) have it so that one display manager can start up either an X11 or a Wayland session. That indicates that it might make sense to extend the current display manager modules to support starting Wayland compositors.
