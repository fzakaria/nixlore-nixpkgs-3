From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix DHCPv6 and reverse path filtering with firewalld
Date: Sun, 27 Dec 2026 15:55:27 +0000
Message-ID: <607961.c8124348553@nixpkgs.nixlore.dev>
In-Reply-To: <607961@nixpkgs.nixlore.dev>
References: <607961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607961#issuecomment-8124348553
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly looks good. However, since this changes the effective filtering for existing `firewalld` users (`strict` was actually `loose`, and local IPv6 traffic wasn't RPF-checked by default), could you add a line to the release notes?
