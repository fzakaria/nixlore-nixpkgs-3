From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoupgrade fails on laptops with wi-fi
Date: Sun, 24 Nov 2019 23:53:00 +0000
Message-ID: <73945.c557942585@nixpkgs.nixlore.dev>
In-Reply-To: <73945@nixpkgs.nixlore.dev>
References: <73945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73945#issuecomment-557942585
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was!

Units failing to start without a default available can require `network-online.target`. However, this is almost always a bad idea. Internet connectivity can come and go, especially on laptops travelling around, connecting to various WiFi networks. `network-online.target` also is reached once, and then stays pretty much active.

Almost always, it's a better idea to make services somewhat resistant to network outages, either by making them fail and letting systemd restart it (`Restart=on-failure`, `RestartSec=10`), or by adding that kind of retry logic (plus finally giving up) to the executed service itself.
