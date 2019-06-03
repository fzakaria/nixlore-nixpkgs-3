From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document: bridged nixos-container to get IP via DHCP
Date: Mon, 03 Jun 2019 08:43:52 +0000
Message-ID: <62131.c498167907@nixpkgs.nixlore.dev>
In-Reply-To: <62131@nixpkgs.nixlore.dev>
References: <62131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62131#issuecomment-498167907
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works when i set the IP on the bridge!

```
  networking = {
    ...
    bridges = {
      br0 = {
        interfaces = [ "enp0s25" ];
      };
    };

    interfaces = {
      br0.ipv4.addresses = [
        { address = "192.168.10.214"; prefixLength = 24; }
      ];
    };

    nameservers = [ "192.168.50.253" "192.168.10.254" ];
    defaultGateway = { address = "192.168.10.254"; interface = "br0"; };
};
```
