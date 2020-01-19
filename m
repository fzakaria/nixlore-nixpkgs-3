From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 23:13:35 +0000
Message-ID: <78011.c576058496@nixpkgs.nixlore.dev>
In-Reply-To: <78011@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#issuecomment-576058496
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how do I disable packages for python2? All I can think of is adding the attribute to python3Packages instead of all python packages, but it seems like that would only be for a single python3 version instead all of the python3 versions which might be preferred?

```
[cole@xeep:~/code/nixpkgs-ha-pkgs-plex]$ nix-build -A python2Packages.plexauth
error: aiohttp-3.6.2 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)

[cole@xeep:~/code/nixpkgs-ha-pkgs-plex]$ nix-build -A python2Packages.plexwebsocket
error: aiohttp-3.6.2 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
