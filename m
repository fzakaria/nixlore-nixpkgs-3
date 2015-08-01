From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sat, 01 Aug 2015 18:25:22 +0000
Message-ID: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the nixos-minimal-14.12.496.5f7d374-x86_64-linux.iso I am trying to install on [vultr](https://www.vultr.com/)

```
[root@nixos:~]# nixos-install
building the system configuration...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/nix-cache-info’ after 5 seconds...
```

curl hangs during the SSL handshake:

```
[root@nixos:~]# curl -vvvv https://cache.nixos.org/nix-cache-info
* Hostname was NOT found in DNS cache
*   Trying 54.192.195.147...
* Connected to cache.nixos.org (54.192.195.147) port 443 (#0)
* successfully set certificate verify locations:
*   CAfile: /etc/ssl/certs/ca-bundle.crt
  CApath: none
* SSLv3, TLS handshake, Client hello (1):
```

the same command without SSL works just fine. It it possible that SSLv3 is not supported by CloudFront anymore ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9081
