From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hamster-time-tracker doesn't start on current 15.09
Date: Fri, 11 Sep 2015 13:23:29 +0000
Message-ID: <9780.c139544558@nixpkgs.nixlore.dev>
In-Reply-To: <9780@nixpkgs.nixlore.dev>
References: <9780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9780#issuecomment-139544558
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, then I guess it's a different setting in my config that pulls in gconf (not GNOME).

I don't think applications can specify dbus service dependencies, because that goes against NixOS principle (installing applications with nix-env cannot affect the global system). So in that regard, I don't know who to blame :-)
There _could_ be a programs.hamster.enable nixos option (that sets `services.dbus.packages = [ gconf ]`), but I don't think that its a perfect solution (you have to do two things to get one app working).
