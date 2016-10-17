From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useNetworkd overwrites gateway if ipv4 and ipv6 are both specified
Date: Mon, 17 Oct 2016 13:56:58 +0000
Message-ID: <19620.c254214675@nixpkgs.nixlore.dev>
In-Reply-To: <19620@nixpkgs.nixlore.dev>
References: <19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19620#issuecomment-254214675
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this code looks broken...
Ugly untested fix:

```
genericNetwork = override:
let gateway = optional (cfg.defaultGateway != null) cfg.defaultGateway 
  ++ optional (cfg.defaultGateway6 != null) cfg.defaultGateway6;
in {
  DHCP = override (dhcpStr cfg.useDHCP);
} // optionalAttrs (gateway != [ ]) {
  gateway = override gateway;
} // optionalAttrs (domains != [ ]) {
  domains = override domains;
};
```
