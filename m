From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Sat, 18 Mar 2017 22:33:42 +0000
Message-ID: <23474.c287579792@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287579792
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt 5 does actually have a dependency on GTK3 now (in nix-store -qR) so what about adding needed additional wrapping to wrapQtProgram?

I thought it was supposed to `dlopen(libgtk)` at runtime to avoid retaining a dependency. Either that is broken or I misunderstood how it works.

> One needs to add paths to GTK3 gsettings schemas and GIO paths to dconf; I'll try to do it later if @ttuegel agrees with the general direction.

That would be fine with me. You will need to fork `make-qt-wrapper.sh` because Qt < 5.7 do not have GTK support, but Qt >= 5.7 do have it. There is also a separate setup hook `make-qt-wrapper-darwin.sh` for Darwin. I'm not sure if `qgtk` is disabled on Darwin, but it it probably should be. (Ostensibly, the point of `qgtk` is for Qt apps to integrate into GTK-based desktop environments, but there aren't such on Darwin!)
