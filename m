From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: disallow sub in requireFile
Date: Mon, 12 Sep 2022 10:03:24 +0000
Message-ID: <42637.c1243505230@nixpkgs.nixlore.dev>
In-Reply-To: <42637@nixpkgs.nixlore.dev>
References: <42637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42637#issuecomment-1243505230
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to create a second trivial builder with a different name to disambiguate the semantics. requireFile can be very useful as a way to describe a file that can be obtained from a binary cache _only_, because it was built non-reproducibly by some user of the system. (I know it is not an ideal setup, but it is handy sometimes, if not the only option). `requireFile` name does not carry the meaning that nix is not allowed to fetch it for you.
