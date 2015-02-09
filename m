From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 09:30:12 +0000
Message-ID: <6208.c73479453@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73479453
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@valeriangalliat I understand the use case (and poetering's explanation) and I'm not against this feature. I'm just worried people will stick to some oldschool thinking and not use what ipv6 gives us :)

Personally, for servers, I tend not to think about "the main ip". Instead, I configure services to each get their own private ip. That way, the outside still has no clue about system internals (whether there's 1 server or many, whether services run in a container or not) and I found stuff like traffic shaping and firewalling to become much easier.

The "applicance sandbox" case is served very well by just handing 1 application a personal ip address. No need to worry about exactly which ports are used and how and check if this changes on upgrades. Firewalling and traffic shaping really becomes per-application :)
