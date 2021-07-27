From: "lagoda-antithesis" <lagoda-antithesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Tue, 27 Jul 2021 18:00:43 +0000
Message-ID: <57936.c887716939@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-887716939
X-GitHub-Login: lagoda-antithesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to track down a rust build that wasn't reproducible across machines, I'm pretty sure that this PR introduced a non-reproducibilty, because `codegen-units` actually changes the resulting binary. 

I opened an [issue](https://github.com/NixOS/nixpkgs/issues/130309) with a demonstration, but was advised to comment here by @nh2.
