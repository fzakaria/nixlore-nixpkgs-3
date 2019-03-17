From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 17 Mar 2019 22:25:21 +0000
Message-ID: <57429.c473721264@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-473721264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't care much about exposing a config file, so my eyes would skip past this option. In a way it's always exposed, through `systemctl show`, for example, or using `nix repl` or probably just `nixos-option`.
So I think the reloading behavior is more relevant than exposed or not. Perhaps the option should be `enableReload`. Also I'd like the default to be `true`, although that might break someone's [workflow](https://xkcd.com/1172/). Either way, this should be in the changelog.
