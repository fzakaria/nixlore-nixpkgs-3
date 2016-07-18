From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: add up/down scripts for xl2tpd
Date: Mon, 18 Jul 2016 19:29:19 +0000
Message-ID: <17037.c233432759@nixpkgs.nixlore.dev>
In-Reply-To: <17037@nixpkgs.nixlore.dev>
References: <17037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17037#issuecomment-233432759
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz, yes, you are right. I'm trying to add client side functionality to the module. May be I should separate server and client configs like it was done for `openvpn` module? BTW, redirects are needed only for `pppd`, and I can generate xl2tpd-config file with the help of `pkgs.writeScript`. I'm not sure about `environment.etc` because multiple instances will have intersecting configs/scripts, and this approach should be investigated.
