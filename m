From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq fails to restart during nixos-rebuild switch
Date: Wed, 10 Jan 2018 20:40:28 +0000
Message-ID: <20863.c356729632@nixpkgs.nixlore.dev>
In-Reply-To: <20863@nixpkgs.nixlore.dev>
References: <20863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20863#issuecomment-356729632
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody finding this, I've been using the following workaround for quite some time:

```
systemd.services.dnsmasq = {
  requires = [ "network.target" ];
  wants = [ "systemd-networkd-wait-online.service" "network-online.target" ];
  after = [ "systemd-networkd-wait-online.service" "network-online.target" ];
};
```

which will delay the dnsmasq start enough to succeed. This is if you are using systemd-networkd for managing the network configuration.
