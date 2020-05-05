From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd is started before mac addresses are set
Date: Tue, 05 May 2020 19:52:55 +0000
Message-ID: <74471.c624271789@nixpkgs.nixlore.dev>
In-Reply-To: <74471@nixpkgs.nixlore.dev>
References: <74471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74471#issuecomment-624271789
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also confirm on 20.03.  This worked fine in 19.09.  Since I reboot infrequently my work around is to `systemctl restart dhcpcd`.  I think it also sorts itself out if I just leave it for 10 minutes, but I haven't double checked that.

```
  networking.useDHCP = false;
  # Bridge for connecting VMs seamlessly.
  networking.bridges.br0.interfaces = [ "enp10s0" ];
  networking.interfaces.br0.useDHCP = true;
  networking.interfaces.br0.macAddress = "70:88:88:88:6c:e1";
```
