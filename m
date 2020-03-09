From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Mon, 09 Mar 2020 22:27:10 +0000
Message-ID: <82185.r371557617@nixpkgs.nixlore.dev>
In-Reply-To: <82185@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#pullrequestreview-371557617
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great, thank you! Feel free to ignore the two nits, which are mostly “this is the style I prefer” changes. However, the question about the name of the executable is important, I think, in order to avoid future breaking changes should it have been a mistake.

Also, I see you created the users with `users.users` and created the directory with `systemd.tmpfiles`. This works perfectly well, but nowadays we try to limit our user creation and use `DynamicUsers` as much as possible, like https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/freeswitch.nix#L86-L101 .
Do you think that this solution would be possible to apply to anki-sync-server?
