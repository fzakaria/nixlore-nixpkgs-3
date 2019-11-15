From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Fri, 15 Nov 2019 22:52:25 +0000
Message-ID: <72480.c554560206@nixpkgs.nixlore.dev>
In-Reply-To: <72480@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#issuecomment-554560206
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has the same problem, ofborg just doesn't catch it. On x86_64 macOS, the `toRustTarget` function returns `x86_64-apple-darwin-unknown`, which will probably cause the rustc build to fail because that is not a target triple Rust knows about.
