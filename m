From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoneminder auto-upgrades are not supported
Date: Sat, 26 Jan 2019 17:47:58 +0000
Message-ID: <54630.c457850725@nixpkgs.nixlore.dev>
In-Reply-To: <54630@nixpkgs.nixlore.dev>
References: <54630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54630#issuecomment-457850725
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at zoneminder_1.30.4+dfsg-2.debian.tar.xz in debian/TODO.Debian it says:
```
### Run `zmupdate.pl` from service control scripts (init.d, service) on start?

 Automatic upgrade will break "one DB, many zoneminders" setup (unimportant?).
```
and there is no mention of the zmupdate.pl in the scripts. Are you sure Ubuntu has support for this?

My personal opinion is that automatic upgrades are not such a great thing. While there are provided migrations to upgrade the database, there doesn't seem to be an official way to downgrade. This conflicts with the nature of Nix where we expect seamless version changes in any direction. Having user manually run zmupdate.pl ensures that they are aware of the upgrade and prepared for consequences.
