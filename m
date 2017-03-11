From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd times out while waiting from server response
Date: Sat, 11 Mar 2017 07:11:39 +0000
Message-ID: <23708.c285849250@nixpkgs.nixlore.dev>
In-Reply-To: <23708@nixpkgs.nixlore.dev>
References: <23708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23708#issuecomment-285849250
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you use the same arguments I provided you?

You should see:
```
PORT    STATE SERVICE
123/udp open  ntp
| ntp-info:
|_  receive time stamp: 2017-03-10T16:22:49
```

Otherwise it looks like your network filter ntp, in which case there is not much we can do on nixos's side.
The default firewall should allow outgoing network connections without restrictions (`iptables -S` would be interesting)
