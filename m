From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: enable strictDeps, enable structuredAttrs
Date: Thu, 17 Dec 2026 12:03:44 +0000
Message-ID: <603387.c7805311105@nixpkgs.nixlore.dev>
In-Reply-To: <603387@nixpkgs.nixlore.dev>
References: <603387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603387#issuecomment-7805311105
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> change looks fine, but why is this needed? what's the context for it?

Preparation for https://github.com/NixOS/nixpkgs/issues/178468 / https://github.com/NixOS/nixpkgs/issues/205690 : I'm explicitly migrating packages that cause large amounts of rebuilds to make it easier to test and migrate more leafy packages later (Hydra will build and cache the explicitly migrated packages when all dependencies are migrated). I've picked a number of important packages to work towards and this one is a (transitive) dependency of `arrow-cpp`.
