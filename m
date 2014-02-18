From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Tue, 18 Feb 2014 17:29:41 +0000
Message-ID: <1076.c35409911@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-35409911
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course we can fix it for the specific case of the Hydra module, but in general we cannot rely on having a globally unique registry of uids (i.e. `ids.nix`). (In fact, given that there are only 1000 system uids, we would soon run out of uids...)

In any case, it's a regression, since it breaks NixOS configs that specify users without a uid. Of course, we could just write in the release notes that people have to look up those uids manually and add them to the config, but that doesn't seem very nice.

Slightly crazy idea: we can generate uids by hashing the username. Uids are 32 bits nowadays, so the odds of a collision aren't that bad...
