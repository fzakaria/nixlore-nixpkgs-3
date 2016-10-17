From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Pass required --report-stats opt
Date: Mon, 17 Oct 2016 19:04:46 +0000
Message-ID: <19591.c254301946@nixpkgs.nixlore.dev>
In-Reply-To: <19591@nixpkgs.nixlore.dev>
References: <19591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19591#issuecomment-254301946
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line immediately before the lines you highlighted guards that check with `if config_args.generate_config`, which afaict we are not passing. The option should be harmless, but shouldn't be necessary. I'd like to understand what exactly @eqyiel observed rather than just reverting the change and forgetting about it, so we can determine if there's a bug elsewhere (perhaps even upstream).
