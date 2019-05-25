From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Sat, 25 May 2019 12:54:20 +0000
Message-ID: <61742.c495916319@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-495916319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that at least worked for that specific error, then I needed to add a whole bunch more stuff:

- nspr
- gnome2.GConf
- libXdamage
- libXfixes
- libXtst
- libXScrnSaver

This made the launcher succeed, but to actually launch the game I also needed to add `jdk` for Java.

I'm wondering, will every game require having to tweak the dependencies? Because that seems far from optimal. On other distro's you can just install the libraries needed and be done, and lutris probably expects that, but with NixOS's `buildFHSUserEnv` I don't think that's possible.
