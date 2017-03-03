From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My DNS setup no longer works.
Date: Fri, 03 Mar 2017 04:34:56 +0000
Message-ID: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My local system looks up hostnames by `dnscrypt-proxy`, via a `bind` cache/forwarder. The system was built Feb 19th, with nixpkgs version "17.09pre102441.45344fd". However, trying to upgrade my OS results in DNS queries timing out now. Upon startup, the systemd service `update-dnscrypt-resolvers` fails; I'm unsure if this is a cause or effect.

The relevant stuff from my configuration.nix:

``` nix
{
  #DNSCrypt
  services.dnscrypt-proxy.enable = true;
  services.dnscrypt-proxy.resolverName = "okturtles"; 
  services.dnscrypt-proxy.ephemeralKeys = true;
  services.dnscrypt-proxy.localPort = config.myMachines.localDNSProxyPort;

  networking.dnsExtensionMechanism = true;

  services.bind =
  {
    enable = true;
    forwarders = ["127.0.0.1 port ${toString config.myMachines.localDNSProxyPort}" ];
    cacheNetworks = ["127.0.0.0/24" "10.1.1.0/24"];
  };
}
```


## Technical details

* System: "17.09pre102441.45344fd"
* Nix version: 1.11.6
* Nixpkgs version: "17.09pre102441.45344fd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23431
