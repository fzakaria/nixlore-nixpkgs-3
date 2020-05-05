From: "ksevelyar" <ksevelyar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pi-hole
Date: Tue, 05 May 2020 08:48:30 +0000
Message-ID: <61617.c623934193@nixpkgs.nixlore.dev>
In-Reply-To: <61617@nixpkgs.nixlore.dev>
References: <61617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61617#issuecomment-623934193
X-GitHub-Login: ksevelyar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates? I would consider assisting, or packaging this myself if not.

Could you explain why you want pi-hole? Why you don't want to use plain dnsmasq? Is it dashboard or performance?

```
 services.dnsmasq.enable = true;
  services.dnsmasq.extraConfig = ''
    domain-needed
    bogus-priv
    no-resolv

    server=208.67.220.220
    server=8.8.4.4
    
    listen-address=::1,127.0.0.1,192.168.0.1
    bind-interfaces
    
    cache-size=10000
    log-queries
    log-facility=/tmp/ad-block.log
    local-ttl=300

    conf-file=/etc/nixos/assets/hosts-blocklists/domains.txt
    addn-hosts=/etc/nixos/assets/hosts-blocklists/hostnames.txt
  '';
```
https://github.com/ksevelyar/dotfiles/blob/b633fa5b725988c8b521e5f99984e25bc13be1e5/modules/router.nix#L36-L55

https://github.com/notracking/hosts-blocklists
