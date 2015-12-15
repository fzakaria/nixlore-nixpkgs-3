From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Tue, 15 Dec 2015 22:40:46 +0000
Message-ID: <5071.c164920134@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-164920134
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting either a X11 or Wayland session from an X11 display manager is not _that_ hard. SDDM and GDM can both do that, it's just up to NixOs to allow it. We just need to point toward the right *.desktop files and fire the Wayland compositor on top of the existing tty.

Getting to boot directly on Wayland on the other hand, **that** is challenging, and IMHO much more meaningful. I don't know about you but if I run Wayland it is not to see a Xorg process permanently running in the background.

I think that allowing this will heavily affect both the current logind-dm-xorg relationship and the functionalities exposed through the `xserver` module. 

I'm eager to see your coming work @auntieNeo. I won't be of much help except packaging some additional Wayland window managers and writing services and options for them.
