From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Thu, 07 Apr 2016 00:54:23 +0000
Message-ID: <14417.c206638315@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-206638315
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update from the upstream bug report:
- `GTK_*` environment variables shouldn't be used and some of them are deprecated (`GTK_IM_MODULE_FILE` and `GTK_THEME`)
- Instead of patching environment variables, they prefer patches to fix default behavior of gtk; So it is very unlikely they will use this solution.

From the [bug report](https://bugzilla.gnome.org/show_bug.cgi?id=764551):

> I would be much more interested in patches that fix cache file locations like that or just make gtk work without the cache than I am in adding extra environment variables as a 'quick fix'.
> The long term vision for this is that we want to move away from loading modules for these things altogether. GTK+ should just use the preferred input method framework of the platform it is running on (for Linux, that would be ibus), not let the use switch between dozens of unmaintained and half-working alternatives. 

So shall we merge the PR an keep this patch until upstream fixes the default functionality or try a different approach?
