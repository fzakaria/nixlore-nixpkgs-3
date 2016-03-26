From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sat, 26 Mar 2016 19:22:00 +0000
Message-ID: <14019.c201913378@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-201913378
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes OK, can we do a partial revert of a91161a by bringing back `gtkPlugins` only? I can tell you (as one of the Qt maintainers) that `qtPlugins` isn't necessary, breaks things for KDE users, and doesn't work in many cases anyway.

> I personally like @wengxt GTK3_IM_MODULE_FILE proposition, and I wonder if in the gtk3 builder it could be possible to enable it for only for NixOS so it won't affect nix users on other platforms?

No, there isn't a way to determine NixOS vs. other Linux in the builder. We could patch GTK 3 so that it will fallback to `GTK_IM_MODULE_FILE` if `GTK3_IM_MODULE_FILE` is unset. If we're going to do this, we should also patch it for all the other environment variables it reads.
