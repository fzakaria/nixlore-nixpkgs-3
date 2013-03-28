From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Thu, 28 Mar 2013 09:52:53 +0000
Message-ID: <405.c15577080@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405#issuecomment-15577080
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c: It's possible that _dynamic_ binary cache is enough, I'm not sure. It's a bit deprecated, however, as it's said to need nontrivial computation on the server-side.

It is also recommended for testing large changes pre-merge, so you 
should just get mainstream packages from static cache and _then_ get the
rest from dynamic cache.

I try not to use it when nixos.org static binary cache does have what 
I need, of course.

> Using buildenv instead of the separate packages should change very little as only paths change, nothing else.
> 
> wine evaluation: do you have any idea how to add passthru attributes to buildEnv output? Another option is to take wine's libdrm from elsewhere.

I think we could take top-level libdrm.
