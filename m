From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: Expose less information to servers
Date: Sat, 01 Sep 2018 17:32:21 +0000
Message-ID: <45813.c417875144@nixpkgs.nixlore.dev>
In-Reply-To: <45813@nixpkgs.nixlore.dev>
References: <45813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45813#issuecomment-417875144
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should make this change because some routers may reject this `vendorclassid`, and the user cannot override it in `extraConfig`. As per `dhcpcd.conf(5)`:
 
>   vendclass en data
             Add the DHCPv6 Vendor Indetifying Vendor Class with the IANA assigned Enterprise Number en with the data.  This option can be set more than once to add more data, but the
             behaviour, as per RFC(3925) is undefined if the Enterprise Number differs.

So I'm afraid it's up to the user to set this manually if they want to expose less information.
