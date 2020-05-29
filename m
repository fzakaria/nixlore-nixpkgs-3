From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dbus session changes break notifications with Dunst
Date: Fri, 29 May 2020 16:03:32 +0000
Message-ID: <88691.c636053599@nixpkgs.nixlore.dev>
In-Reply-To: <88691@nixpkgs.nixlore.dev>
References: <88691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88691#issuecomment-636053599
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright! That explains things, you're not actually invoking `dunst` anywhere?

Adding to `i3.extraPackages` is only an alias for adding `dunst` to your `environment.systemPackages`. It doesn't actually set up a service or anything like that.

I'm installing/running `dunst` with home-manager.
