From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2 network manager services linked - network manager does not start
Date: Thu, 26 Sep 2019 16:12:13 +0000
Message-ID: <69547.c535576714@nixpkgs.nixlore.dev>
In-Reply-To: <69547@nixpkgs.nixlore.dev>
References: <69547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69547#issuecomment-535576714
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some additional information:

There are 2 services defining the name "org.freedesktop.NetworkManager":
```
cd /etc/systemd
grep -R  'BusName=org.freedesktop.NetworkManager'
system/NetworkManager.service:BusName=org.freedesktop.NetworkManager
system/network-manager.service:BusName=org.freedesktop.NetworkManager
md5sum system/NetworkManager.service                                                                                                                                /etc/systemd
ccd57956db610a7be9f7ec48ef177d90  system/NetworkManager.service
md5sum system/network-manager.service                                                                                                                               /etc/systemd
ccd57956db610a7be9f7ec48ef177d90  system/network-manager.service
lrwxrwxrwx 1 root root 109 Jan  1  1970 system/network-manager.service -> /nix/store/zkhl3larmcj52p4kd1dhqmqkjpak334f-network-manager-1.18.2/etc/systemd/system/network-manager.service
lrwxrwxrwx 1 root root 108 Jan  1  1970 system/NetworkManager.service -> /nix/store/zkhl3larmcj52p4kd1dhqmqkjpak334f-network-manager-1.18.2/etc/systemd/system/NetworkManager.service


```
They point to the same file in the nix store.
