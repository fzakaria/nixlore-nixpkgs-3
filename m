From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Wed, 14 Feb 2018 10:57:45 +0000
Message-ID: <34957.c365568189@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-365568189
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a) drop the -inotify package

Won't just dropping thep ackage lead to errors while updating? Isn't there
something like a deprecated flag that would just give a warning?

> b) add an "ExecStartPre" script that runs sed against the config file if useInotify is enabled and replaces fsWatcherEnabled="false" with fsWatcherEnabled="true".

Its a bit scary to just overwrite those options.
If somebody has enabled this for some folders and disabled it for others, his config will be irrevocably lost once he triggers `useInotify`.
But maybe its still the best option.
