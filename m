From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: Nix expression to obtain configured IPv4 DHCP address
Date: Fri, 26 Jan 2018 09:10:35 +0000
Message-ID: <34266.c360724824@nixpkgs.nixlore.dev>
In-Reply-To: <34266@nixpkgs.nixlore.dev>
References: <34266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34266#issuecomment-360724824
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of `keepalived` a virtual ip address needs to be defined which is not being used yet, but if the real_servers get their IP via DHCP, it doesn't seem obvious how to make something that works in different cloud environments, on virtual networks, and physical networks without introducing a lot of complexity. 

I need an operation, which creates some virtual ip, but I don't particularly care which one as long as it can be routed. 

The keepalived module seems to be unusable in its current form then, because of the above problem.
