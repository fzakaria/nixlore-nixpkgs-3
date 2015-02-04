From: "thorhop" <thorhop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Wed, 04 Feb 2015 07:47:43 +0000
Message-ID: <1053.c72804672@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-72804672
X-GitHub-Login: thorhop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this issue keeps popping up on IRC. I didn't get this issue when installing kde4, but now that I'm running with **desktopManager.kde5.enable = true;** and  _mysql_ is not pulled as a dependency within that package set. This means any application trying to use _akonadi_ will fail outright. Shouldn't _akonadi_ be directly dependent upon _mysql_? This is assuming ofc that **pkgs/desktops/plasma-5.1** calls _akonadi_ from **pkgs.desktops.kde-4.14.support.akonadi** since the plasma repo for neither 5.1 or 5.2 contain an _akonadi_ package (and I couldn't find out what **KF5akonadi** was).

@ttuegel Thoughts?
