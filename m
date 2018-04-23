From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poor quality of aria2 package
Date: Mon, 23 Apr 2018 10:31:59 +0000
Message-ID: <34241.c383529801@nixpkgs.nixlore.dev>
In-Reply-To: <34241@nixpkgs.nixlore.dev>
References: <34241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34241#issuecomment-383529801
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the module is probably of poor quality, however, as it is now it works as intended and does not do any obvious harm in the default configuration.

> there is no webui

You're free to use any of the available. There's at least one that definitely works and seems to be maintaned: http://ariang.mayswind.net/ There's a hosted latest version, if you're not inclined to host yours: http://ariang.mayswind.net/latest/

> the service only listens locally

Which is the indended default behaviour. Download manager is predominantly a desktop service, however, it can be used on a file server by opening the ports and connecting to it via some client.

> Why install a daemon you can't control :D I mean yes you can use uGet with it, but first thats not very obvious and 2nd if you use a gui for downloading you likely don't need a daemon anyway.

But you can? In the case of using Aria2 for downloading and seeding torrent files it's perfectly reasonable to launch the UI (either web or desktop) on demand and have the daemon work in the background.

The real problem at the moment is that the module doesn't load the saved session on launch. It can be loaded by adding the ``--input-file`` option[1].

[1] https://aria2.github.io/manual/en/html/aria2c.html#cmdoption-i
