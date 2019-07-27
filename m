From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine-{unstable,staging}: 4.9 -> 4.12.1
Date: Sat, 27 Jul 2019 18:02:32 +0000
Message-ID: <65368.r267477071@nixpkgs.nixlore.dev>
In-Reply-To: <65368@nixpkgs.nixlore.dev>
References: <65368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65368#pullrequestreview-267477071
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS x86_64

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on ARCHITECTURE
- [x] executables tested on ARCHITECTURE
- [x] all depending packages build

##### Comments

* Run only the wine/wine64 binary in wine packages, with http://bulanci.cz/ singleplayer mode (there was running joke about trying to get the game work on Wine around 2010 ;)

* Only wineWowPackages (and variants) produced wine64 binary, others only 32 bit wine.

* On first launch wine (and also winetricks, which I presume is wrapper around wine) prompted me to download and install wine-mono, when I did that, it did run a c# hello world for me. WineWowPackages did not ask me to download mono and were able to run hello world straight away, even wineWowPackages.minimal.
    * Is this expected? I thought wine-mono is built into wine.

* Winetricks asked for update: You are running winetricks-20190310, latest upstream is winetricks-20190615!

* On my machine, icons in lutra are somehow broken, I figure the maximize, minimize, close window icons should look differently, and the buttons on the right side of the window are laid out weirdly?

![lutris](https://user-images.githubusercontent.com/17877663/61997970-5d224780-b0a9-11e9-82cd-c874e69abe6d.png)

* Haven't expected that it will take whole day to compile this ;P
