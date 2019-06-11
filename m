From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: move docs to correct location
Date: Tue, 11 Jun 2019 01:02:02 +0000
Message-ID: <62442.c500646401@nixpkgs.nixlore.dev>
In-Reply-To: <62442@nixpkgs.nixlore.dev>
References: <62442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62442#issuecomment-500646401
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, putting the help files directly into root of the installation isn't very nice, as they will get symlinked into environments this way. Isn't there some easy way of overriding the path that is searched for help files?

While I agree in part, this is the pattern that FreeCAD follows (it's not really FHS compliant). These are the directories created in the current version:

```
$ ls -l /nix/store/rgg0d1rmc1wb6l8fybsanxpjsf05k5y9-freecad-0.18.2/
total 24
dr-xr-xr-x  2 root root 4096 Jan  1  1970 bin
dr-xr-xr-x  5 root root 4096 Jan  1  1970 data
dr-xr-xr-x  3 root root 4096 Jan  1  1970 Ext
dr-xr-xr-x  2 root root 4096 Jan  1  1970 lib
dr-xr-xr-x 35 root root 4096 Jan  1  1970 Mod
dr-xr-xr-x  7 root root 4096 Jan  1  1970 share
```

The `doc` directory would be there too except the fixup phase moves it to `$out/share/doc`.

Another approach would be to have a subdirectory like `$out/freecad` that all the resource directories get created in. Happy to look into that (presumably it's possible by just setting the install prefix, but I haven't investigated yet).
