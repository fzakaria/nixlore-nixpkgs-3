From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Fri, 23 Feb 2018 17:14:28 +0000
Message-ID: <34957.c368074938@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-368074938
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't the config be in /etc/xdg or something like that if it runs under root?

Possible, but nobody should be running this as root.

> And how should we deal with the synthing-inotify package then?

We cannot deal gracefully with someone adding it to ```environment.systemPackages``` but if they do```services.syncthing.useNotify``` it's pretty straight forward.
