From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service recommendedTlsSettings leads to B grade on SSL test
Date: Fri, 06 Oct 2017 12:21:00 +0000
Message-ID: <28493.c334739163@nixpkgs.nixlore.dev>
In-Reply-To: <28493@nixpkgs.nixlore.dev>
References: <28493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28493#issuecomment-334739163
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glusterfs also seems to somehow want an `/etc/ssl/dhparam.pem`; if not present, it continues to work but logs something like

```
[2016-11-24 09:37:07.174449] E [socket.c:4102:socket_init] 0-samba-official-client-3: failed to open /etc/ssl/dhparam.pem, DH ciphers are disabled
```

(see https://bugzilla.redhat.com/show_bug.cgi?id=1398237)

So it would be nice to know what the best way is to generate it on NixOS.
