From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do not set DESTDIR in makeFlags
Date: Thu, 01 Aug 2019 16:16:56 +0000
Message-ID: <65718.c517357119@nixpkgs.nixlore.dev>
In-Reply-To: <65718@nixpkgs.nixlore.dev>
References: <65718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65718#issuecomment-517357119
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some documentation on this could also go a long way. I've written up some basic docs:

------

The global configure policy of Nixpkgs (which should be set for you when using autotools, but not necessarily other build systems) is:

- prefix: ```"$(out)"```
- destdir: ```""```
- sysconfdir: ```"/etc"```
- localstatedir: ```"/var"```
- disable static, enable shared

It's a fairly common mistake to do ```DESTDIR=$(out) PREFIX=$(out)```, which is incorrect and ends up getting you a directory structure that looks like ```/nix/store/...-.../nix/store/...-.../...```.

To make sure installation happens correctly, you sometimes have to override make install flags like so:

```
installFlags = [ "sysconfdir=$(out)/etc" "localstatedir=$out/var" ];
```
