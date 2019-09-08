From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a wifi hotspot doesn't work
Date: Sun, 08 Sep 2019 12:31:38 +0000
Message-ID: <67956.c529198289@nixpkgs.nixlore.dev>
In-Reply-To: <67956@nixpkgs.nixlore.dev>
References: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956#issuecomment-529198289
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I googled one of the other parts of the error message (`Activation: (wifi) association took too long, failing activation`), and found a thread of a ubuntu user having problems with his intel chipset (using the iwlwifi driver): https://ubuntuforums.org/showthread.php?t=2173329. I also found that iwlwifi apparently doesn't work very well with the 802.11n protocol. (Source: https://www.linux.com/tutorials/tips-and-tricks-get-most-out-your-linux-wifi/)
 So I added these two lines in a new file `/etc/modprobe.d/iwlwifi.conf`:
```
options iwlwifi 11n_disable=1
options iwlwifi wd_disable=0
```
And now it works!! Hooray!
According to this post: https://superuser.com/questions/924559/wifi-connection-troubles-solved-why-does-my-fix-work the `bt_coex_active` option also sometimes seems to cause problems. 

I couldn't find the .conf file in Arch, so I don't know how they do it. Also this does not appear to be a problem with _all_ intel wifi cards as I had a friend fail to replicate it with a different intel wireless card (`Intel Corporation Dual Band Wireless-AC 7265`).
Since I've gotten it to work on my setup I don't know if I should close this issue or wait for a fix to be introduced to the repo?
