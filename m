From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipelight lacks mozilla plugin
Date: Fri, 09 Dec 2016 08:59:53 +0000
Message-ID: <21004.c265965339@nixpkgs.nixlore.dev>
In-Reply-To: <21004@nixpkgs.nixlore.dev>
References: <21004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21004#issuecomment-265965339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Even though the expression has this bit:
>
>```nix
>postInstall = ''
>  $out/bin/pipelight-plugin --create-mozilla-plugins
>'':
>```
>
>That build step doesn't create any output in the build log. There is no sign of error, but still the plugin isn't built.

Clarification requested: does the following command work:
```
LANG=en_US.ISO8859-1 LC_ALL= WINE=$(nix-build --no-out-link '<nixpkgs>' -A pipelight.wine)/bin/wine WINEPREFIX=$HOME/.wine-pipelight WINEARCH=win32 MOZ_PLUGIN_PATH=$(nix-build --no-out-link '<nixpkgs>' -A pipelight)/lib/pipelight/ firefox
```
That is approximately (up to locale and a trivial nix-build wrapper) the command I have used when I last used pipelight. I didn't care enough to learn how to install everything fully properly, and I needed to override both locale and Wine anyway.

>The reason for wanting pipelight for firefox is to watch HBO Nordic

Oh well, I had a more annoying reason to need pipelight… But I did use it with Firefox, succesfully.

By the way, it looks like Firefox changes about plugins may break pipelight relatively soon…
