From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sun, 22 Mar 2020 03:19:53 +0000
Message-ID: <81626.c602141701@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-602141701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the remaining extensions where applicable, tested all the non-broken ones and marked the broken when I encountered issues.

* tilingnome seems to work with just a single warning:
    ```
    Mar 22 03:38:52 kaiser .gnome-shell-wr[2009]: JS WARNING: [/home/jtojnar/.nix-profile/share/gnome-shell/extensions/tilingnome@rliang.github.com/extension.js 51]: reference to undefined property "_tilingnome"
    ```
* topicons-plus is broken since 3.34, there is a fix on master that makes it sort of working but it is still buggy so I marked it as broken
* remove-dropdown-arrows works without update
* night-theme-switcher – already use Adwaita dark so :woman_shrugging: upstream says it should work so let's trust them (though it seems to show ton of asserts from Geary running in the background and maybe even [crashed](https://gist.github.com/jtojnar/8b546256b032a0ebfe2a0b74f38d71c0) it)
* impatience – already have animations disabled :woman_shrugging: reported to work https://github.com/timbertson/gnome-shell-impatience/issues/20, with master no errors in journal at least

Did not touch already broken extensions that have been updated in the meanwhile, their maintainers can handle that if they still use them.
