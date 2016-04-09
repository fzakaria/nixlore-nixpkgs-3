From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sat, 09 Apr 2016 18:55:38 +0000
Message-ID: <14417.c207833347@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207833347
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One way we could fix this issue without breaking existing packages is to patch GTK 2 and 3 to search NIX_PROFILES for an immodules.cache file. I patched Qt 5 this way for its plugins. We could have GTK search each profile for a file $PROFILE/etc/gtk-{2,3}.0/immodules.cache. This simultaneously solves the backwards-compatibility problem, it allows users to override the system immodules.cache, and it works on non-NixOS systems.

@ttuegel That sounds like a cleaner approach, I made an implementation [here](https://github.com/ericsagnes/nixpkgs/tree/fix/gtk-immodules-cache2). It is working fine with `gedit` (gtk3) and `geany` (gtk2). It trigger long mass rebuilds. 
This fixes #14019 but does nothing for #5053.
Should I make a new PR with the NIX_PROFILES version and close this one?

@taku0 thanks for testing, I have no idea about what can be the cause as other gtk apps are working. Does the NIX_PROFILES [version](https://github.com/ericsagnes/nixpkgs/tree/fix/gtk-immodules-cache2) work any better?
