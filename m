From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set networking interface broadcast address
Date: Sat, 24 Jun 2017 08:51:27 +0000
Message-ID: <26809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26809
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside configuration.nix we can set
networking.interfaces ip address, and its netmask:

```
networking.interfaces = { 
  eth0 = { 
    ip4 = [ { address = "192.some.ip.addr"; prefixLength = 32; } ];
    macAddress = "00:00:some:mac";
  }; 
};
```

We can also set default gw and nameservers:
```
networking.defaultGateway.address = "192.some.default.gateway";
networking.nameservers = [ "192.some.name.server" ];
```

But there's no way to set the broadcast address for the interface???
Is this correct or am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26809
