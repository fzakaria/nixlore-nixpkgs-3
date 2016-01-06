From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 3.1.0 -> 3.1.7 with ehmry's service module and bug fixes
Date: Wed, 06 Jan 2016 21:39:15 +0000
Message-ID: <9245.c169471184@nixpkgs.nixlore.dev>
In-Reply-To: <9245@nixpkgs.nixlore.dev>
References: <9245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9245#issuecomment-169471184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unjordy I used to think so, but in the case of netatalk I have the interface that netatalk listens on in my `trustedInterfaces` anyway, because open-by-default is not consistent among the other local services. And protecting ports that have services listening on them is more important than closed ports anyway.

I think the best thing to do is to put a `port` option on every service where it is practical so that they can be referenced by the firewall configuration, like this:
`firewall.allowedTCPPorts = with config.services; [ netatalk.port rsyncd.port ];`
