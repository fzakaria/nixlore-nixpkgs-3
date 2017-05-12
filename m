From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 06:01:20 +0000
Message-ID: <25706.c300991146@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-300991146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not intuitive, but if you set:

```
services.dnsmasq.resolveLocalQueries = false;
```

You will have your /etc/resolv.conf link back.

Otherwise your dnsmasq will source the dns server it got from systemd-networkd: 
```
conf-file=/etc/dnsmasq-conf.conf
resolv-file=/etc/dnsmasq-resolv.conf
```
