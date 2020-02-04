From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change `nix.maxJobs` default to reflect remote builds
Date: Tue, 04 Feb 2020 17:03:52 +0000
Message-ID: <79183.c582012151@nixpkgs.nixlore.dev>
In-Reply-To: <79183@nixpkgs.nixlore.dev>
References: <79183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79183#issuecomment-582012151
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this does not make sense to me. Remote builds do not allocate a build user (see `build.cc`, the only place where we allocate a build user is in `DerivationGoal::startBuilder()`).
