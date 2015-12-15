From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: fix source hash
Date: Tue, 15 Dec 2015 13:37:34 +0000
Message-ID: <11732.c164766824@nixpkgs.nixlore.dev>
In-Reply-To: <11732@nixpkgs.nixlore.dev>
References: <11732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11732#issuecomment-164766824
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh `fetchgit` with `leaveDotGit` is a bit of a nightmare and is often nondeterministic (there's a ticket about it, but the basic gist is that it's an ill-defined spec). So removing the `leaveDotGit` would've made `fetchgit` work deterministically, but `fetchFromGitHub` is also deterministic and potentially far more efficient for repos with big histories.
