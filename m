From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: fix glava wants to load shaders from /etc/xdg/glava
Date: Sun, 24 Nov 2019 17:55:12 +0000
Message-ID: <74052.c557911874@nixpkgs.nixlore.dev>
In-Reply-To: <74052@nixpkgs.nixlore.dev>
References: <74052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74052#issuecomment-557911874
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking if maybe you switch to meson you can use the flag
* https://github.com/jarcode-foss/glava/blob/05067c74ed0fa644eafa427cb4eb832c939043e7/meson_options.txt#L13

Though what's really confusing is why this doesn't use
* https://developer.gnome.org/glib/unstable/glib-Miscellaneous-Utility-Functions.html#g-get-system-config-dirs

 only for linux. Then you can add `$out/etc/xdg` to `XDG_CONFIG_DIRS` with a wrapper.
