From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP lib: Better extensible attrsets
Date: Wed, 05 Dec 2018 02:26:18 +0000
Message-ID: <51213.c444334990@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213#issuecomment-444334990
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there's a separate issue that it makes little sense to implement a DSL and try it out in one step: One cannot know a priori if the abstraction works, and changing C++ Nix everytime the abstraction needs tweaking is too slow a debug cycle.

Changes like this raise the bar, slowly kneading nixpkgs into shape towards the final DSL. Both the refactoring of existing packages and fleshing out of the DSL can take place incrementally. Only once we've converged on a stable interface that's used by a wide range of package does it make sense to freeze and enshrine it with new syntax.
