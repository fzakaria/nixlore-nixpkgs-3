From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter-ui: refactored to make the fetchzip hash match upstream zip
Date: Fri, 23 Nov 2018 14:20:09 +0000
Message-ID: <50794.c441252389@nixpkgs.nixlore.dev>
In-Reply-To: <50794@nixpkgs.nixlore.dev>
References: <50794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50794#issuecomment-441252389
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @kyrias 

Fonts are considered as data rather than "application" packages. So they are made to be fixed-output derivation on purpose. This way we ship a single binary for all platforms.
See previous PRs: https://github.com/NixOS/nixpkgs/pull/46198#pullrequestreview-153117333 / #28164 / #28161

To make automatic updates easier, we'd rather teach bots about fixed-output derivations.
See https://github.com/ryantm/nixpkgs-update/issues/92

I'll close this PR and correct the expected hash in #50782 instead.
