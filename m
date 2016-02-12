From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 15:35:28 +0000
Message-ID: <12927.c183376657@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183376657
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: So you just listen to the loopback interface and/or UNIX sockets and you're good to go. I mean instead of netfilter we could add a generic option which defines which ports you want to listen on that is implemented by modules _and_ netfilter, also checking against something like `netstat -ntlpeu` during activation (after the services are being started) so we can deliberately break misbehaving modules so we can fix them. And even if you want to have netfilter enabled, you can still use that generic option for the "firewall" module instead of `networking.firewall.allowed*Ports`.
