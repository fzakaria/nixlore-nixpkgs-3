From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cage: init at 0.1.1
Date: Thu, 29 Aug 2019 17:33:34 +0000
Message-ID: <67652.c526286040@nixpkgs.nixlore.dev>
In-Reply-To: <67652@nixpkgs.nixlore.dev>
References: <67652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67652#issuecomment-526286040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could add another alias, make the default what most people would expect:

```
cage = callPackage ../applications/window-managers/cage { xwayland = null; };

cage-x11 = callPackage ../applications/window-managers/cage { };
```
although, this seems kind of backwards, generally you want the default to be untouched maybe something like this:
```
cage = callPackage ../applications/window-managers/cage { };

cage-x11 = callPackage ../applications/window-managers/cage { withXWayland = true; };
```
and just have the switch default to false `withXWayland ? false`
