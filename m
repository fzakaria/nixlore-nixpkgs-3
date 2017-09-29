From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd: also load builtin modules
Date: Fri, 29 Sep 2017 10:28:42 +0000
Message-ID: <29768.c333091570@nixpkgs.nixlore.dev>
In-Reply-To: <29768@nixpkgs.nixlore.dev>
References: <29768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29768#issuecomment-333091570
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd comes with default units for systemd-nspawn interfaces:

```
lrwxrwxrwx  54 root 29 Sep  9:55 80-container-host0.network -> /etc/static/systemd/network/80-container-host0.network
lrwxrwxrwx  51 root 29 Sep  9:55 80-container-ve.network -> /etc/static/systemd/network/80-container-ve.network
lrwxrwxrwx  51 root 29 Sep  9:55 80-container-vz.network -> /etc/static/systemd/network/80-container-vz.network
lrwxrwxrwx  43 root 29 Sep  9:55 99-default.link -> /etc/static/systemd/network/99-default.link
```

However I currently chase down a NixOS-specific bug, where `Driver=veth` never matches.
