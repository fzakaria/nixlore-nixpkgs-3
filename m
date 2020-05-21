From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 21:59:26 +0000
Message-ID: <88546.c632368048@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632368048
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so be it. My understanding, still, is that `sudo -E` or adding `env_keep` directives to `/etc/sudoers` was necessary to propagate any environment variables through `sudo`.

That seems in contrast to what this PR will do, which will cause `doas` to propagate the environment by default.

However, maybe this is a non-issue. Is it typical for `doas` to `keepEnv` by default on other distros? Is it more important that we follow expectations for `doas`? Otherwise, I am naively assuming there is a reason that `sudo` acts this way by default and we might want to consider that.
