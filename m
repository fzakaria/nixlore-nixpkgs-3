From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What's the difference between utillinux-1003.1-2008 and util-linux-2.33.1?
Date: Sat, 10 Aug 2019 07:21:02 +0000
Message-ID: <65812.c520126154@nixpkgs.nixlore.dev>
In-Reply-To: <65812@nixpkgs.nixlore.dev>
References: <65812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65812#issuecomment-520126154
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please explain where you found those names?
`utillinux` is the attribute of the package. I.e. when you clone nixpkgs and run `nix-build -A utillinux` you build it.
`util-linux` is the name of the package. It's defined inside its derivation and thus will be used as the name for the derivation and output files.

See:
```
$ nix-build -A utillinux
/nix/store/fp3byq8v647xdydsqh1xpls4sm5v4vbg-util-linux-2.33.2-bin
```
