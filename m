From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes some time after syncing files
Date: Sun, 18 Feb 2018 22:53:00 +0000
Message-ID: <31929.c366555607@nixpkgs.nixlore.dev>
In-Reply-To: <31929@nixpkgs.nixlore.dev>
References: <31929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31929#issuecomment-366555607
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I just switched dropbox over to docker the other day too. This software is just too much headache for NixOS. If anyone wants details, I'm using this image: https://hub.docker.com/r/janeczku/dropbox/

and I have these aliases:

```
alias dropbox="docker exec -it dropbox dropbox"
alias dropbox-start="docker run -d --restart=always --name=dropbox \
  -v /home/league/Dropbox:/dbox/Dropbox \
  -v /home/league/.dropbox:/dbox/.dropbox \
  -e DBOX_UID=1000 -e DBOX_GID=100 janeczku/dropbox"
```

The container seems to survive suspending (and rebooting?) though one time it seemed to not be able to find its way back onto the network, so it stopped syncing. I just did `docker stop dropbox` and then reran `dropbox-start`.
