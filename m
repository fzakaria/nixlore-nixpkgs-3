From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss service broken with mysql
Date: Tue, 27 Feb 2018 12:23:38 +0000
Message-ID: <35469.c368856688@nixpkgs.nixlore.dev>
In-Reply-To: <35469@nixpkgs.nixlore.dev>
References: <35469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35469#issuecomment-368856688
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments. I may have mislead you by the example I gave, sorry.. It was just meant for reproducing the failing command at the command line, but the actual command in the service definition doesn't use `sudo`:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L545
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L508

There's no `sudo` in that service definition when using mysql, so if I understand correctly, the problem isn't related to `sudo`. So I don't understand why the authentication fails.
