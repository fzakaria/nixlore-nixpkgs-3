From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkd: allow to supply own unit files
Date: Thu, 17 Nov 2016 02:18:15 +0000
Message-ID: <20482.c261135470@nixpkgs.nixlore.dev>
In-Reply-To: <20482@nixpkgs.nixlore.dev>
References: <20482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20482#issuecomment-261135470
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about an in-between solution, making `systemd.network` also accepting strings with a `either` so the following can be done:

```
systemd.network = {
  enable = true;
  networks.eth0 = ''
    [Match]
    Name = eth0

    [Network]
    DHCP = v4
    Address = 2a03:4000:13:31e::/64
    Gateway = fe80::1
    IPv6AcceptRA = no
  '';
};
```

or with a dedicated `configFile` option like sometime seen in other modules:

```
systemd.network = {
  enable = true;
  networks.eth0.configFile = ''
    [Match]
    Name = eth0

    [Network]
    DHCP = v4
    Address = 2a03:4000:13:31e::/64
    Gateway = fe80::1
    IPv6AcceptRA = no
  '';
};
```

So the user can chose to use either the attrs way or the copy-paste way, and the config files can still be managed by the networkd module?
