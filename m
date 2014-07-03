From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] use wrapper to set LUA_PATH variable to fix #3036
Date: Thu, 03 Jul 2014 17:36:41 +0000
Message-ID: <3137.c47960680@nixpkgs.nixlore.dev>
In-Reply-To: <3137@nixpkgs.nixlore.dev>
References: <3137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3137#issuecomment-47960680
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing gets into the system or default profile "by accident". The system profile contains what's inside environment.systemPackages, the default profile is what "root" installed with nix-env, and lastly, your user profile is what you installed with nix-env as your own user.

I don't think there exists a separate `$CURRENT_PROFILE` thing (I assume you mean the path to the user profile). But `$NIX_PROFILES` contains three elements, the last being the user profile. So you can use that. AFAIK, it will always point to `$HOME/.nix-profile`, which is a symlink to a user's profile.

What problems do you see with "system" and "default" profiles?

My only concern is introducing build-time impurities, i.e. if building something lua based _with nix_  sees any of the lua modules installed on the system that is not listed in the package expression. But nix doesn't set `$NIX_PROFILES` in builder environments, so I don't think there will be any trouble.
