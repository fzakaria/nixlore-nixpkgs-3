From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: generalize beam related interpreters and packages
Date: Mon, 25 Jul 2016 17:03:22 +0000
Message-ID: <17240.c235015809@nixpkgs.nixlore.dev>
In-Reply-To: <17240@nixpkgs.nixlore.dev>
References: <17240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17240#issuecomment-235015809
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 elixir 1.3 changed bix such that the `--no-deps-check` no longer worked consistently. Even with that elixir would try to go out and check the hex registry. That broke a large number of packages. Fortunately or unfortunately, I don't think there are a lot of elixir users on nix, so the impact has been minimal. In 1.3.2 Jose added the `MIX_NO_DEPS` to address the problem. I should have a PR out with an update to the build infrastructure that supports that flag and a new import of hex-packages.
