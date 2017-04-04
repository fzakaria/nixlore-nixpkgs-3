From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Tue, 04 Apr 2017 01:09:59 +0000
Message-ID: <24314.c291358530@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-291358530
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into #18946, I think the solution is rather simple: `setEnvironment` and `shellInit` should be wrapped in `status --is-login`. In the case of a non-login shell, the environment would be inherited from the parent. The bash module does the same, it puts them in `/etc/profile` - read only for login shells.

Although I have to admit, I have no idea why `$__ETC_PROFILE_SOURCED` exists, since `/etc/profile` would only be sourced in login shells and not subshells? Can login shells be nested? @edolstra bcbe2dce4c7d11f1e96edb85d498c56ffdc391f2

If we're going to parse the initialization variable for bash and zsh in fish, that makes me wonder why we're not doing the same in all shell modules (or just use a common variable).
