From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert is not working: no result for queries
Date: Fri, 10 Mar 2017 19:02:54 +0000
Message-ID: <23710.c285755765@nixpkgs.nixlore.dev>
In-Reply-To: <23710@nixpkgs.nixlore.dev>
References: <23710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23710#issuecomment-285755765
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is looking for plugins in hardcoded [paths](https://github.com/albertlauncher/albert/blob/1dc801973e1fb7b340f4948d1d6528ed22efd9b9/src/lib/albert/src/pluginsystem/extensionmanager.cpp#L53-L57).
This is indeed not working well in nix case as albert plugins are in the nix store.
A workaround could be to use `makeWrapper`/`wrapQtProgram` to automatically set the plugin path with `-p` as you pointed like:

```
wrapQtProgram $out/bin/albert --add-flags "-p $out/lib/albert/plugins/"
```
