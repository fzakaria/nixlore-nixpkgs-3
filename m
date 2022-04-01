From: "ipochto" <ipochto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create virtual ip
Date: Fri, 01 Apr 2022 17:51:10 +0000
Message-ID: <10909.c1086180294@nixpkgs.nixlore.dev>
In-Reply-To: <10909@nixpkgs.nixlore.dev>
References: <10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-1086180294
X-GitHub-Login: ipochto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To create a virtual IP or Interface alias (as the debian wiki called it), you can just specify multiple IPs like this:
> 
> ```
>     interfaces = {
>       ens3.ip4 = [
>         { address = "192.168.0.2"; prefixLength = 24; }
>         { address = "192.168.0.3"; prefixLength = 24; }
>       ];
>     };
> ```
> 
> So this issue can get closed now :)

Hi there.

But you've mentioned : 
> when i use this configuration, i have 2 ips on eth0, but i need a second interface to apply iptables rules to it.

With this solution you still have a single interface.
