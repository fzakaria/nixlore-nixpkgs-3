From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN not working inside container
Date: Sun, 18 Sep 2016 21:03:16 +0000
Message-ID: <18708.c247878694@nixpkgs.nixlore.dev>
In-Reply-To: <18708@nixpkgs.nixlore.dev>
References: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-247878694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the permission of the tun device from within the service in such a container. It is the same as the as expected (with ls). The service has also all capabilities the container has (with getpcaps $$).
Other security frameworks such as Apparmor/SElinux are not active. The syscall trace of openvpn provided by sysdig looks sane to me, but I don't know, why openvpn is not allowed to open `/dev/net/tun`

```
open fd=-1(EPERM) name=/dev/net/tun flags=3(O_RDWR) mode=0
```

**UPDATE** Maybe it has something to do with systemd's `DeviceAllow` feature? 

https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html

This list is already restricted at container startup, but maybe it is further restricted for a service?
