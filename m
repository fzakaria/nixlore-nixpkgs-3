From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.elasticsearch.listenAddress does not work with special values like '_eth0_'
Date: Sat, 19 Nov 2016 19:32:54 +0000
Message-ID: <20560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20560
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The postStart script of elasticsearch fails when a special values like `_local_` or `_eth0:ipv4_` ( https://www.elastic.co/guide/en/elasticsearch/reference/2.4/modules-network.html#network-interface-values ) is used for services.elasticsearch.listenAddress as the script expects an IP or a hostname.

Using an ip as listenAddress ist not always a viable option especially when generating NixOS images upfront for a dynamic deployment (e.g. on Azure or EC2)

I am not sure how to address this issue. Perhaps one shall check netstat output to find out which ip was bound to?

### Steps to reproduce
```
services = {
  elasticsearch = {
    enable = true;
    listenAddress = "_local_";
  };
};
```

/cc @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20560
