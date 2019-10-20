From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Sun, 20 Oct 2019 16:52:27 +0000
Message-ID: <71052.c544270064@nixpkgs.nixlore.dev>
In-Reply-To: <71052@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#issuecomment-544270064
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done services yet with NixOS, so I'm probably not the best to review.  One comment though: could we make `-d` mandatory instead of default, so that imwheel never daemonizes itself, and drop the ExecStop=pkill line?  (Edit: this would be systemd `Type=simple` vs `Type=forking`)
