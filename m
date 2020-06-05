From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 05 Jun 2020 06:51:44 +0000
Message-ID: <76542.c639293927@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-639293927
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth after this update, my mail works fine. I use the parameter `myhostname` - http://www.postfix.org/postconf.5.html#myhostname

> https://git.launchpad.net/postfix/commit/?id=ebe0c0010f461ed5986a09ea686f191d601a4fd7 seems like the patch they were carrying in the past.

Checked with this patch, `postconf -d` checking correctly.
But my `hostname` parameter is different for mail and system.

```
postconf -d
mydomain = _my_domain_.pw
myhostname = mail._my_domain_.pw

hostname --fqdn
mail._my_domain_.pw
```

Is this fix needing?
