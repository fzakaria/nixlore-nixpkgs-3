From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid collisions between essential packages
Date: Wed, 08 May 2019 14:49:16 +0000
Message-ID: <61138.c490517171@nixpkgs.nixlore.dev>
In-Reply-To: <61138@nixpkgs.nixlore.dev>
References: <61138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61138#issuecomment-490517171
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19.03, `nix-build -E 'with (import <nixpkgs> {}); buildEnv { name = "test"; paths = [coreutils procps]; }'` creates a environment where `kill` and `uptime` come from `coreutils`.  This feels backwards to me, since procps seems to be the more specific package, but :man_shrugging: @rnhmjoj I'm assuming this PR retains this behavior?
