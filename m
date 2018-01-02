From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 02 Jan 2018 05:49:59 +0000
Message-ID: <33132.c354706468@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-354706468
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only reason I haven't merged this yet is that I still need to rebuild rtmidi/glut dependents in order to ensure that updates don't break anything. I should receive access to aarch64-build-box pretty soon, then I'll be able to do that.

Great ! If you need anything to be done, which helps you please let me know. But I must mention I'm using the stable channel and I'm pretty new to everything in NixOS.

> I'm not sure if it's flexible enough for Nix, perhaps it tries to write in Nix store which would mean it's not an option.

I just checked this again and it install the packages into `~/.Rack` so this should not be a problem.

> Now you need to do a bit of hunting as not all the plugins are available via plugin manager.

That is true.

I suggest we put the vcvrack upstream as it is for now. And I create a ticket for me
* separate the plugins into `vcvrackPlugins.<name>` nix-packages.
