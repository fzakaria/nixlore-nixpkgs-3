From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Wed, 22 Jan 2020 22:09:36 +0000
Message-ID: <75539.c577409518@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-577409518
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just seeing this, it would have been good if it had followed the same interface as `lib/generators.nix`;
that is naming the options `mkX` instead of `renderX`. The `fn {} val` interface is the same, luckily.

Not entirely sure what the separation in `renderList/Option/Bool` is for, one argument with pattern match would suffice I think. As long as it’s new like this, can we still change the interface?
