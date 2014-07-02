From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] use wrapper to set LUA_PATH variable to fix #3036
Date: Wed, 02 Jul 2014 22:58:26 +0000
Message-ID: <3137.c47847878@nixpkgs.nixlore.dev>
In-Reply-To: <3137@nixpkgs.nixlore.dev>
References: <3137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3137#issuecomment-47847878
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looping over the profiles is working:
https://github.com/flosse/nixpkgs/commit/7ac69f42ca6d6513db0b6baa409946c1deec07fe

But by doing this means all libs were found even if they weren't installed explicitly. Aren't there any variables like `$CURRENT_PROFILE`? so that `system` and `default` wouldn't cause problems?
