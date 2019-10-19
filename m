From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Sat, 19 Oct 2019 21:09:44 +0000
Message-ID: <71390.c544197529@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-544197529
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning Could it be possible to do similar without security wrappers and systemd?
Or is that not supported well in nixos?

I also believe this is an experimental feature, so I don't think it's on by default.
So perhaps we should respect this and just make it easily configurable for the user.

Could you add an option `services.gnome3.core-shell.realtimeScheduling` (not sure how we feel about camel case there), and optional gsettings override?
```
[org.gnome.mutter]
experimental-features=['rt-scheduler']
```
