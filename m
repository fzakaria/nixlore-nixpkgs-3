From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Mon, 03 Oct 2016 13:02:39 +0000
Message-ID: <17933.c251099953@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-251099953
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review, I squashed the commits and removed the WIP flag so the PR is now ready to merge.

> It should be written with 077. If it's readable by the world, this is bad, since it contains private key material.

Unfortunately, actually any file in the Nix store is world readable, handling private files in the nix store is an open and complex [problem](https://github.com/NixOS/nix/issues/8).

This is well known problem and other modules also suffer this limitation, but I am afraid there is nothing that can be done in this PR scope to fix that.
