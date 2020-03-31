From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-emoji: init at 2.1.2
Date: Tue, 31 Mar 2020 18:38:12 +0000
Message-ID: <83753.c606801060@nixpkgs.nixlore.dev>
In-Reply-To: <83753@nixpkgs.nixlore.dev>
References: <83753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83753#issuecomment-606801060
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the reason that file can't be found is that `$out/share` is not a part of `XDG_DATA_DIRS` (`$out/share/all_emojis.txt` is what it wants to find).

I could make a patch that forces the path to be `$out/share/all_emojis.txt` (would also need to be done for the clipboard script), sidestepping the traversal through `XDG_DATA_DIRS` and the need to find a way to wrap it. It feels kinda icky; the alternative is to modify the rofi wrapper itself to prefix the `XDG_DATA_DIRS` with every plugin's `$out/share` path.

Which do you think is more preferable? I lean towards modifying the wrapper, but I'll defer to you (or anybody else who has an opinion on this).

EDIT: Would this matter in the case where the plugin has no `/share`? e.g. `rofi-calc`, another plugin, has no `/share` directory...
