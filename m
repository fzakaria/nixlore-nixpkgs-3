From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 11:08:57 +0000
Message-ID: <56227.c469640106@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469640106
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I'm :-0.5: on doing it the way @Infinisil proposes because I feel like those `map`s just copy things around without justification.

probably you talk about my proposal =) You already do `builtins.removeAttrs` and `(//)`, so it won't do more memory moves than it is already.

> It might not seem to be controversial in this PR but I have a feeling it will get controversial if it gets its own PR. :)

Just resurrect https://github.com/NixOS/nixpkgs/pull/56109/files and rename flag to `config.scopeOverrides`. That PR generated zero discussions, so I guess eveyrbody is fine with that. IMO such internals should be exposed (and we know SLNOS would be it's user). Maybe a little doc alongside `packageOverride` with a note in docs that it has similar to `packageOverrides` mass-rebuild consequences.
