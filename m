From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Wed, 02 Dec 2020 22:37:25 +0000
Message-ID: <72367.c737538234@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-737538234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure how to check if the right config file was read. But this is how it looks after a reload:

```
Dec 02 23:33:46 schinken systemd[1]: Reloading Prosody XMPP server.
Dec 02 23:33:46 schinken prosody[2564]: mod_posix: Received SIGHUP
Dec 02 23:33:46 schinken prosody[2564]: startup: Reloading configuration file
Dec 02 23:33:46 schinken systemd[1]: Reloaded Prosody XMPP server.
Dec 02 23:33:47 schinken prosody[2564]: petabyteboy.de:tls: Certificates reloaded
```

But then again I never saw bad log messages before so this might be the same state as when this issue was reported.
