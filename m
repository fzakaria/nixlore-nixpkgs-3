From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Mon, 06 Aug 2018 18:20:43 +0000
Message-ID: <44524.c410803626@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410803626
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm. Redhat does this. Archlinux puts dhcpcd after network. Ubuntu does not apply any network target to dhcpcd. Ubuntu's networking target is bound to `network-online.target`. Our nginx service is mainly bound to `network.target` because binding nginx to an ip only makes sense if the ip is fixed, in which case it can be set statically.
