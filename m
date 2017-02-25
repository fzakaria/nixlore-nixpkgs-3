From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Sat, 25 Feb 2017 12:52:21 +0000
Message-ID: <23024.c282482112@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-282482112
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why you need networkd? Could you precise a bit your use case?
Since cloud-init can do several retry to fetch datas, we could assume it will be able to get them.
Moreover, since it is possible to use cloud-init without network (by attaching an iso that contains datas), I thiknk we should not depend on networkd.
