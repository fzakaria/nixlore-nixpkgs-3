From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Wed, 14 Feb 2018 10:02:35 +0000
Message-ID: <34957.c365554196@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-365554196
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it is. The nice way to handle this would be something like:

a) drop the -inotify package
b) add an "ExecStartPre" script that runs sed against the config file if ```useInotify``` is enabled and replaces ```fsWatcherEnabled="false"``` with ```fsWatcherEnabled="true"```.
c) update the description for ```useInotify``` option to reflect the situation

If you take a stab at a PR, please ping me on it and I'll help out.
