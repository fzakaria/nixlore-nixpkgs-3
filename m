From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: useNetworkd overwrites gateway if ipv4 and ipv6 are both specified
Date: Mon, 17 Oct 2016 10:21:20 +0000
Message-ID: <19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19620
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Specifying the following configuration breaks the creation of the default gateway:

``` nix
networking = {
  useNetworkd = true;
  defaultGateway = "1.2.3.4";
  defaultGateway6 = "2400:0:0::1";
};
```

Only the ipv6 gateway is configured, not the ipv4 gateway leaving the machine unable to connect.

Removing the ipv6 configuration makes it work again.

I think the following code is to blame:

``` nix
genericNetwork = override: {
  DHCP = override (dhcpStr cfg.useDHCP);
} // optionalAttrs (cfg.defaultGateway != null) {
  gateway = override [ cfg.defaultGateway ];
} // optionalAttrs (cfg.defaultGateway6 != null) {
  gateway = override [ cfg.defaultGateway6 ];
} // optionalAttrs (domains != [ ]) {
  domains = override domains;
};
```
### Steps to reproduce

As above.
## Technical details
- NixOS: 17.03.git.231592aM (Gorilla)
- Nix: nix-env (Nix) 1.11.4
- nixpkgs: 17.03.git.f82c855M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19620
