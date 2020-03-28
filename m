From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 22:12:02 +0000
Message-ID: <83111.c605526378@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-605526378
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests would be nice, though it would be a little awkward without NixOS modules, and I'm not sure there are tests for things that don't have integration at all like that? I'd like to add a module with test for at least one of these servers, but that's blocked on deciding which to switch to :)

For what it's worth, I've tested both locally with various conditions (symlinks in and out of the store, etc.) and they match the behaviour of the nginx path (though more efficient: the nginx path causes at least one unconditional syscall and allocation for every request, which I think is unfortunate). I'll see if I can find the time to generalize the existing nginx test and fix the conflict.
