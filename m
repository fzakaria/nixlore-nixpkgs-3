From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Wed, 01 May 2019 04:11:07 +0000
Message-ID: <50242.c488206796@nixpkgs.nixlore.dev>
In-Reply-To: <50242@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#issuecomment-488206796
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this seems in good shape now!

That said, this may not be needed anymore-- iptables now includes `ebtables`, and `pkgsMusl.iptables` works properly AFAIK and includes an ebtables binary.

I haven't investigated the static/dynamic issue mentioned, but since void-linux has deprecated their ebtables package for iptables it probably already works or can be made to work readily.

All that said, as long as we have this package and don't replace it with iptables on all arch's,
maybe it's worth these fixes anyway...?
