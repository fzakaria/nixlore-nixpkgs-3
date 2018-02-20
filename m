From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Tue, 20 Feb 2018 15:00:08 +0000
Message-ID: <34957.c367004471@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-367004471
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synthing apparently plans to offer an [option that does basically the same](https://github.com/syncthing/syncthing/blob/89f929b4b0a8cdd5a6fe2a3803d6da7772611596/gui/default/syncthing/core/syncthingController.js#L1744): Simply set the `fsWatcherEnabled` Option `true` for all folders.

Since its also an option that you'd generally set for all folders anyways (at least I'd think so), maybe its a good idea in this case. It would probably be less confusing than just having `useInotify` be a noop. Then people would think inotify is used when it is not anymore.

What do you think @Moredread ?
