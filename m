From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Fri, 10 Mar 2017 02:59:45 +0000
Message-ID: <19703.c285559722@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-285559722
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I am not shure its the approprietive place to ask that question, but I want to try out that packages idealy in a container, but thats not that important.

I checked out the nextcloud branch from @bjornfor in the container under /root/

and added according to the post:
http://anderspapitto.com/posts/2015-11-01-nixos-with-local-nixpkgs-checkout.html

this to the containers configuration.nix:

```
nix.nixPath = [ "/root" "nixos-config"=/etc/nixos/configuration.nix" ];

  services.lighttpd = {
    enable = true;
    nextcloud.enable = true;
  };
```

sudo nixos-container update nextcloud

I also tried with the absolute path with /var/lib/container... as nixpath. 

I removed the " before the = looks not syntacticaly right. I get then:

error: The option `services.lighttpd.nextcloud' defined in `/var/lib/containers/nextcloud/etc/nixos/configuration.nix' does not exist.

Is that a container specific problem? or what am I doing wrong?
