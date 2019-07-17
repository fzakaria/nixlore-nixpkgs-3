From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Wed, 17 Jul 2019 16:02:05 +0000
Message-ID: <37857.c512345462@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-512345462
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codedmart Hm, hp utility installs some files, so even if device is offline, scanimage gives me the results, however "hp-scan" actually tries to connect.  I forgot, maybe I run some hp thing, which placed files in place, that allowed it to work. You are using sane via network, which is currently not officially supported, so it could be it. Also see #17411 and [wiki](https://nixos.wiki/wiki/Scanners) (scroll all way to bottom).

Meanwhile I will try to remember how I set this up...

Edit: also, may be worth checking, does `sudo scanimage -L` work for you?

The problem with "enum" seem to be fixed with #58515, but I need a reboot to confirm.. :/
Edit2: no, not fixed.
Edit3: nvm, that #58515 is not merged into 19.03 yet.

Can someone merge it into 19.03 please? Ok, I created request: #64990
