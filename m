From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting nginx hangs forever
Date: Fri, 29 Dec 2017 16:57:30 +0000
Message-ID: <33172.c354471411@nixpkgs.nixlore.dev>
In-Reply-To: <33172@nixpkgs.nixlore.dev>
References: <33172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33172#issuecomment-354471411
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh it's getting really strange here.

On the machine where I'm not in the middle of a nixops deploy and corresponding nginx restart hang, I can run `systemctl restart nginx` and in `journalctl -f -t systemd` will appear:

```
Dec 29 16:51:34 node-3 systemd[1]: Stopping Nginx Web Server...
Dec 29 16:51:34 node-3 systemd[1]: Stopped Nginx Web Server.
Dec 29 16:51:34 node-3 systemd[1]: Starting Nginx Web Server...
Dec 29 16:51:34 node-3 systemd[1]: Started Nginx Web Server.
```

as expected.

But on the problematic machine, if I run that command, I get reliably instead:

```
Dec 29 16:45:36 node-1 systemd[1]: Starting consulReady.service...
Dec 29 16:45:36 node-1 systemd[1]: Started consulReady.service.
```

which is a completely different service I wrote that seems to have no dependency with nginx whatsoever.

What's going on? Is this some weird offset error in systemd that gets triggered during the deserialisation of `daemon-reload`, with systemd starting the wrong unit after that, or is there some dependency that I just don't spot?
