From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: Explicitly configure password file
Date: Wed, 05 Jul 2017 08:09:55 +0000
Message-ID: <27131.c313033050@nixpkgs.nixlore.dev>
In-Reply-To: <27131@nixpkgs.nixlore.dev>
References: <27131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27131#issuecomment-313033050
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos services are not covered by travis ci at all. Please use `git-rebase` instead of `git-merge` in future to resolve merge conflicts, as the result is easier to review. Is there a use case, where people want to avoid having the password or password hash stored in nix store? If yes, how can it be achieved with your solution? Now as the password is mandatory and no longer opt-out this would also require a changelog note as it is a breaking change. An alternative would be to only set `password_file` if a password is configured.
