From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rustPlatform.buildRustPackage: export RUST_LOG only when logLevel is set
Date: Wed, 30 Dec 2026 20:08:37 +0000
Message-ID: <605959.r6565747237@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959#pullrequestreview-6565747237
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thank you! we agree that the current behavior is almost certainly undesirable, and this is an improvement. it seems like this was actually a mistake that's been here over a decade, given that this commit tried to not set it by default: https://github.com/NixOS/nixpkgs/commit/d8b0618e6c21fb3c5f8ed17a8030997ea8abf151.

> After this PR, no package in the tree passes `logLevel`. I plan to deprecate it in a follow-up.

much appreciated. <3 we'd very much welcome that follow up; users can set `env.RUST_LOG` manually just fine if for some odd reason they need it during the build.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
