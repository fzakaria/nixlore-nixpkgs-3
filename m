From: "wengxt" <wengxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Tue, 22 Mar 2016 19:16:22 +0000
Message-ID: <14019.c199971369@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199971369
X-GitHub-Login: wengxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, we could patch GTK to look for this cache file under /var somewhere. (This is the only mutable path in Nix.) In fact, we should do this for all the other types of GTK cache file. Unfortunately, this will only work for our users on NixOS, but users on other operating systems should use their own OS's input methods.

AFAIK, to adapt normal unix software to work under nix os path scheme, there are already many patches/hacks/workarounds used right now. Moving cache file to somewhere persistent across reboot but writable looks necessary for NixOS to work with gtk2/3 + input method. I didn't mean that this patch should be upstreamed or something, this will be a NixOS specific patch obviously.

Well, I won't argue about NixOS decision (because I'm not a NixOS user), but I'd suggest that you guys can at least patch gtk3 to make the environment variable of gtk3 uses it own "prefix", e.g. changing it to GTK3_IM_MODULE_FILE. (and GTK3_DATA_PREFIX, for the case in your link). IMHO, coinstallability of gtk2/3 is still important right now.

FYI, Qt4 itself supports QT4_IM_MODULE.
