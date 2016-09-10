From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new input method: fcitx-libpinyin
Date: Sat, 10 Sep 2016 23:43:28 +0000
Message-ID: <18495.c246152463@nixpkgs.nixlore.dev>
In-Reply-To: <18495@nixpkgs.nixlore.dev>
References: <18495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18495#issuecomment-246152463
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, a new fcitx engine incoming!

There is a big issue at the moment though, `libpinyn` build is accessing the network to dowload a file (`http://downloads.sourceforge.net/libpinyin/models/model12.text.tar.gz`) that will make the build fail on Hydra or when `nix.useSandbox` option is set.
This is must be fixed, else `libpinyin` will never have a binary substitute.

The usual way to fix this kind of problem is to fetch the file in the store, copy it in the build source, and make the build not using the network anymore (flags or patch).

A few nitpicks:
- The commit name for the libpinyin update should be `libpinyin: 1.3.0 -> 1.6.0`.
- In `fcitx-libpinyin/default.nix`, `store_path` could have a more explicit name, eg `model_text`.
- If you can write docbook, please add `libpinyin` to the fcitx engines list in the input methods [documentation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/default.xml#L82).
