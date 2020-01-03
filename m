From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 03 Jan 2020 16:56:35 +0000
Message-ID: <76542.c570631298@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-570631298
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should really look at other distros to see what they are doing. Eg: Ubuntu 18.04 cloud image's `/etc/hosts`:

```
127.0.0.1 localhost

# The following lines are desirable for IPv6 capable hosts
::1 ip6-localhost ip6-loopback
fe00::0 ip6-localnet
ff00::0 ip6-mcastprefix
ff02::1 ip6-allnodes
ff02::2 ip6-allrouters
ff02::3 ip6-allhosts
```
It looks like they don't even map the hostname.

There are so many use-cases that it's hard to make it work for all of them.

1. Mapping localhost first. I think this is a good thing :+1: 
2. FQDN mapping. I use DNS. I think FQDN mapping predates the use of DNS. Even when I use /etc/hosts I would map it to the external address.

/cc @globin and @Fpletz who know much more about networking.
