From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not work nftable on linux kernel 4.17
Date: Thu, 23 Aug 2018 19:48:07 +0000
Message-ID: <45483.c415548516@nixpkgs.nixlore.dev>
In-Reply-To: <45483@nixpkgs.nixlore.dev>
References: <45483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45483#issuecomment-415548516
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Found workin variant - 

```
  nixpkgs.config.packageOverrides = pkgs: {
    linux_4_17 = pkgs.linux_4_17.override {
      extraConfig = ''
        NF_TABLES_INET y
        NF_TABLES_NETDEV y
        NF_TABLES_IPV4 y
        NF_TABLES_ARP y
        NF_TABLES_IPV6 y
        NF_TABLES_BRIDGE y
      '';
    };
  };
```
How to need to enble default?
