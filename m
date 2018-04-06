From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Fri, 06 Apr 2018 14:25:53 +0000
Message-ID: <38481.c379269746@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379269746
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to narrow this down a bit further.

When I use GDM/SLiM together with Gnome3, they use the correct keyboard layout. SDDM crashed and could not start Gnome3 but I assume that the login worked and it used the correct keyboard layout aswell because of that.

I switched back to SLiM +  Plasma5 afterwards and the problem was there again. So it seems to have something to do with the desktop manager.

This is also interesting because Gnome3 itself used the US layout. I know that one has to configure the layout in Gnome3 settings, separately from `services.xserver.layout`.

@jtojnar did you do your tests with Gnome3 configured? If so, do you mind testing SLiM and SDDM with Plasma5? GDM didn't work with Plasma5 for me, dropped to a shell immediately.
