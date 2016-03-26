From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sat, 26 Mar 2016 18:23:05 +0000
Message-ID: <14019.c201908644@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-201908644
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I can confirm that reverting a91161aa57f7cfe447a551bafc2d7c6c6bbbe44b on latest unstable fix the problem.
Should we do that as a quick fix for people depending on input methods until we have a cleaner fix?

I personally like @wengxt `GTK3_IM_MODULE_FILE` proposition, and I wonder if in the `gtk3` builder it could be possible to enable it for only for NixOS so it won't affect nix users on other platforms?
