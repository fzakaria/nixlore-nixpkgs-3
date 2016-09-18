From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN not working inside container
Date: Sun, 18 Sep 2016 17:24:57 +0000
Message-ID: <18708.c247860849@nixpkgs.nixlore.dev>
In-Reply-To: <18708@nixpkgs.nixlore.dev>
References: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-247860849
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Opening a device node should not require any special capabilities, just the correct permissions.

```
$ cat /dev/net/tun 
cat: /dev/net/tun: Permission denied
$ chmod 777 /dev/net/tun
$ cat /dev/net/tun
cat: /dev/net/tun: File descriptor in bad state
```

Is running openvpn as user in the openvpn service?
