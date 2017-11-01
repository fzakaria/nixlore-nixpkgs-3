From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Wed, 01 Nov 2017 10:57:00 +0000
Message-ID: <25706.c341075363@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-341075363
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to 17.09 I have this situation.

```
networking.useNetworkd = true;
dnsmasq.resolveLocalQueries = true;
```

I didn't set the `networking.nameservers`.

Now I see that /etc/resolv.conf -> /etc/static/resolv.conf -> /nix/store/50ln38azsnzlv5181mfa10hhmdxqmqxf-systemd-234/lib/systemd/resolv.conf:

```
# This is a static resolv.conf file for connecting local clients to
# systemd-resolved via its DNS stub listener on 127.0.0.53.
#
# Third party programs must not access this file directly, but only through the
# symlink at /etc/resolv.conf. To manage resolv.conf(5) in a different way,
# replace this symlink by a static file or a different symlink.
#
# See systemd-resolved.service(8) for details about the supported modes of
# operation for /etc/resolv.conf.

nameserver 127.0.0.53
```

And also /etc/dnsmasq-resolv.conf -> /etc/static/dnsmasq-resolv.conf -> /run/systemd/resolve/resolv.conf:

```
# This file is managed by man:systemd-resolved(8). Do not edit.
#
# This is a dynamic resolv.conf file for connecting local clients directly to
# all known DNS servers.
#
# Third party programs must not access this file directly, but only through the
# symlink at /etc/resolv.conf. To manage man:resolv.conf(5) in a different way,
# replace this symlink by a static file or a different symlink.
#
# See man:systemd-resolved.service(8) for details about the supported modes of
# operation for /etc/resolv.conf.

nameserver 127.0.0.1
nameserver 192.168.88.1
nameserver 202.171.191.10
```

Shouldn't my `/etc/resolv.conf` be pointing to the same list of nameservers? I want forward all DNS queries to dnsmasq which is on 127.0.0.1. And my dig currently shows the data being received from 127.0.0.53, which is systemd-resolvd's stub listener.
