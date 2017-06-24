From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to set network broadcast address from config
Date: Sat, 24 Jun 2017 11:35:46 +0000
Message-ID: <26196.c310833449@nixpkgs.nixlore.dev>
In-Reply-To: <26196@nixpkgs.nixlore.dev>
References: <26196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26196#issuecomment-310833449
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up using:
```
networking.localCommands = ''
ifconfig eth0 broadcast 192.some.ip.address
'';
```
