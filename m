From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sat, 06 Aug 2016 23:23:32 +0000
Message-ID: <11558.c238054116@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-238054116
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khumba I think you are facing #14019.

To summarize the problem, gtk has a cache for input mrthods set by a env var `GTK_IM_MODULE_FILE`, that can work only with one GTK version at a time, so we have a patched version of GTK2 and GTK3 to look in `NIX_PROFILE` for a special cache file (`/etc/gtk-{2,3}.0/immodules.cache`).

The fix for this, #14568, is in unstable but not in 16.03. (ibus module is present in 16.03).
Using the ibus module from unstable should fix the problem.
