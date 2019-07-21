From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 20:32:17 +0000
Message-ID: <47764.c513585391@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-513585391
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Adressing your points:

> If possible, make the build fail if you provide an invalid layout, when I tested it with an invalid layout it just built it without problem.

If the layout is installed and loaded with `xserver.layout`, the `xkb-validate` tool (thanks to aszlig) will check it by running xkbcomp. So, if the layout has a syntax error, the configuration will not build. It will even show the line/character where the error occured.

> Add at least a good and extensive example for the layout file option, this will be very useful for people wanting to configure that option.

I think I covered pretty much the main use cases in the manual: other examples would be minor variations and quite pointless.

> In particular I still don't think it's a good idea to support file types other than symbols. Those won't be used by anybody (or do you know anybody that does?), so it's essentially dead code that only bloats the module and option listing. If you insist on keeping those then sure, but I'd prefer to not have them included.

Well, yes, it's probably pretty uncommon to define new keycodes, key types, ... but while researching for this patch I've learned there definitely is a niche around this: like designing layouts for new languages or custom keyboards, I have found several applications that render the physical layouts described by xkb_geometry, etc. NixOS would be the only OS around to make this kind of work really easy, also calling it extraLayouts without being able to really define a full xkb layout would not be right.
