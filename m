From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03: ntpd fails to shutdown properly
Date: Mon, 09 Apr 2018 21:23:26 +0000
Message-ID: <38627.c379898468@nixpkgs.nixlore.dev>
In-Reply-To: <38627@nixpkgs.nixlore.dev>
References: <38627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38627#issuecomment-379898468
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, if you do `systemctl stop ntpd`, it will wait for 90 seconds and then kill the cgroup. If you then do `systemctl start ntpd`, followed by `systemctl stop ntpd` -- it exits immediately, because nothing becomes a zombie and lingers. You can also see `ntpd` start in something like `htop` appropriately, but if you filter zombies out it won't show anything after things go awry. So something is certainly causing ntpd to fail, or something. It still shouldn't be a zombie and systemd should still not lose track of this though, I think...
