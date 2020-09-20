From: "nick87720z" <nick87720z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-sensors-plugin: hddtemp permission denied
Date: Sun, 20 Sep 2020 19:07:28 +0000
Message-ID: <32887.c695823750@nixpkgs.nixlore.dev>
In-Reply-To: <32887@nixpkgs.nixlore.dev>
References: <32887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32887#issuecomment-695823750
X-GitHub-Login: nick87720z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is way better (sane) solution then just setuid'ing hddparm. I got same problem in ubuntu, which I installed to friend laptop. 
Found solution mentioned here: https://askubuntu.com/questions/280440/how-to-get-xfce4-sensors-plugin-to-show-hdd-temperature-in-xfce-panel
At my own system (gentoo) xfce4-sensors-plugin has netcat support enabled together hddparm if emerged with 'hddparm' use flag. In contrast, rules file in ubuntu package doesn't have it. As result - even if I start hddparm daemon manually with all options (as mentioned in replies at above link), it's useless.
