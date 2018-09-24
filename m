From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container forwardPorts get filtered
Date: Mon, 24 Sep 2018 20:34:30 +0000
Message-ID: <46975.c424115361@nixpkgs.nixlore.dev>
In-Reply-To: <46975@nixpkgs.nixlore.dev>
References: <46975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46975#issuecomment-424115361
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
networking.nat.extraCommands = ''iptables -t nat -A nixos-nat-post -d [CONTAINER-LOCAL-ADDRESS] -p tcp --dport [PORT] -j SNAT --to-source [CONTAINER-HOSTADDRESS]'';

networking.nat.forwardPorts = [
      {destination = "[CONTAINER-LOCAL-ADRESS]:[PORT]"; sourcePort = [PORT];}
    ];

```
That works with openvpn in the container, you can then remove also the forwardPorts option from the container, because networking.nat.enable does the same.

I would suggest to include that somehow into the networking / container documentation of nixos or automatically add such a iptables chain for every container that contains a services.openvpn.servers.client option.

Or you could have something like containers.<name>.snat option or I don't know a better name bypass-routing. Maybe: "localSourceAddressTranslation"

Other than that, this bugreport could be closed.
