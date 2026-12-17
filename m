From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Thu, 17 Dec 2026 19:05:00 +0000
Message-ID: <498938.c7817435487@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-7817435487
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly blocking structuredAttrs/strictDeps propagation via Rust's `fetch-cargo-vendor-util`, `pythoncheck.sh`, and `replace-workspace-values`. I wonder if it's worth it to somehow focus on those so we can get more stuff cached on Hydra (although I think that would need too much plumbing to be able to selectively switch on SA/SD) .
It's also an irritant for new packages that rely on it though.

@rntpts Is your testing setup perhaps able to look for problems with this PR?
