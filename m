From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: ensureUsers should allow "with grant option"
Date: Wed, 13 Mar 2019 21:09:06 +0000
Message-ID: <50403.c472606337@nixpkgs.nixlore.dev>
In-Reply-To: <50403@nixpkgs.nixlore.dev>
References: <50403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50403#issuecomment-472606337
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not know this existed, out of sheer interest, may I ask about your use case for this?

It seems like the `GRANT OPTION` can actually be listed like `GRANT GRANT OPTION ON … TO …`, only with `ALL PRIVILEGES` it is required to add it to the end using `WITH GRANT OPTION`. If I understood it correctly, the `GRANT OPTION` is as granular as other permissions, rightt? So something like `ensureUsers.user.withGrantOption = true;` as separate option does not make sense as well, I guess.

Maybe a solution would be to move from the comma-separated permission string to an actual permission list, or better an enum to typecheck for spelling mistakes. Then we could allow `"*.*" = ["ALL PRIVILEGES", "GRANT OPTION"]` and in the implementation we detect that specific combination and convert it to `GRANT ALL PRIVILEGES WITH GRANT OPTION`, while in all other cases it is `GRANT ${concatStringsSep ", " permissions}`.
