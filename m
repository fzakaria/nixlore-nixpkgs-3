From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: fix rpfilter blocking dhcp offers when no ip was bound yet
Date: Mon, 20 Nov 2017 08:45:12 +0000
Message-ID: <31839.c345627859@nixpkgs.nixlore.dev>
In-Reply-To: <31839@nixpkgs.nixlore.dev>
References: <31839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31839#issuecomment-345627859
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right it should be in conntrack. Turns out what I saw was happening because on the public WiFi I am rotating my MAC-Address per connection the DHCP Server would `NACK` my initial REQUEST (since the MAC Address changed and the old lease is still valid for some time).
