From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Sun, 26 Aug 2018 18:50:54 +0000
Message-ID: <45637.c416060226@nixpkgs.nixlore.dev>
In-Reply-To: <45637@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#issuecomment-416060226
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @Mic92 said, `abort` can’t be skipped, while `throw` is skipped by `nix-env`. Most changes from `lib` signal programmer errors, so should stay `abort`. It doesn’t make sense for packages to use `abort` however.
