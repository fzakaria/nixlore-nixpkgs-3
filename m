From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: No device wait for ip address + test
Date: Fri, 12 Feb 2016 13:24:05 +0000
Message-ID: <9836.c183326574@nixpkgs.nixlore.dev>
In-Reply-To: <9836@nixpkgs.nixlore.dev>
References: <9836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9836#issuecomment-183326574
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered an interesting problem with this patch: While it is correct to not wait for the underlying device if the device was inserted directly into the container, this also doesn't wait for the interfaces device if the device is a bridge containing the external interface.

The following (inside my containers definition) exhibits the same symptoms as without the bridge and without this patch.

``` nix
networking.bridges = {
  dmz = { interfaces = [ "eno2" ]; };
  lan = { interfaces = [ "eth0" ]; };
};

networking.interfaces.lan = {
  useDHCP = false;
  ip4 = [{ address = "192.168.1.220"; prefixLength = 24; }];
};
networking.interfaces.dmz = {
  useDHCP = false;
  ip4 = [{ address = "192.168.2.220"; prefixLength = 24; }];
};
```

Maybe a better approach would be to synthesize the udev events for the devices handed into the container? Not that I know anything about udev and systemd…
