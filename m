From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Mon, 23 Sep 2019 20:46:49 +0000
Message-ID: <69302.c534277590@nixpkgs.nixlore.dev>
In-Reply-To: <69302@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#issuecomment-534277590
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin @andir Regarding https://github.com/NixOS/nixpkgs/pull/68096/commits/2b605e96c289b5f43fc31f3c177d6622a2767142, with this change we also can remove the `99-main.network` hack altogether.

As mentioned elsewhere this functionality is inherently broken without manually poking around some other network units anyway; for example to make stuff like `network-online.target` work if you have more than one interface on your system (e.g. `RequiredForOnline=`).
