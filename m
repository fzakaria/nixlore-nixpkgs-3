From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Thu, 02 Jul 2020 22:22:56 +0000
Message-ID: <84221.c653243849@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#issuecomment-653243849
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it looks like I understood things wrong *anyway*.

I do not want `useDHCP` on my br0 interface *I think*, since my NixOS containers all have `localAddress` set. Or do I?

If I didn't that means that this assertion *broke what was already working*.

* * *

**EDIT**: and it looks like that, yes, this assertion is completely breaking my setup that was entirely working. DHCP was not involved with my bridge, and I'm fine with it not being involved with my bridge, but I can't simply say "DHCP all the things" and move along as I could before.

So I was pushed into enabling an option I didn't want by the confusing phrasing and context around the assertion.
