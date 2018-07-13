From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Fri, 13 Jul 2018 01:18:00 +0000
Message-ID: <42871.c404696787@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-404696787
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 things I've noticed so far:

1) I need to define a PAM service for ocserv to actually work with PAM authentication.
`security.pam.services.ocserv = {};`

2) It seems that you've missed a space between --pid-file and /var/run/ocserv.pid in the systemd unit file.

3) ~~I can't seem to get an internet connection out of it at all, even after a sucessful connection to the server. I'm not sure if my [firewall rules](https://hastebin.com/unamojezab.bash) are bad or if it's the package, as it seems to work just fine under a Ubuntu system with an identical ocserv config.~~
Scratch that, it seems that those firewall rules were valid, but for some reason I needed a reboot for them to actually start working... which is odd.
