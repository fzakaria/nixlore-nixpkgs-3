From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Mon, 19 Sep 2016 19:07:20 +0000
Message-ID: <16779.c248091161@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-248091161
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe. If we provided a set of dummy lib*GL*.so libs that would load the corresponding mesa lib via dlmopen or similar calls and map the public mesa symbols into that namespace. That's still a bit nontrivial to implement, but realistic.

It's also possible that the new [glvnd interface](https://github.com/NVIDIA/libglvnd) might make fixing this easier (my knowledge about that is very superficial ATM).
