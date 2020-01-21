From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: add openssh to PATH
Date: Tue, 21 Jan 2020 17:39:19 +0000
Message-ID: <78107.c576795343@nixpkgs.nixlore.dev>
In-Reply-To: <78107@nixpkgs.nixlore.dev>
References: <78107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78107#issuecomment-576795343
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah well. We have to agree on what we are actually fixing though? #78106 gives the example of `morph build` (build subcommand) failing because of openssh missing. This is obviously wrong, since morph can build machine expressions just fine without ever needing ssh.

I kinda feel that morph _shouldn't_ be nixpkgs-wrapped with openssh, since it is possible to use morph as a standalone build tool, without ssh. But i _do_ agree that `morph build` should stop failing when openssh is missing on $PATH. See my proposed upstream PR regarding that issue: DBCDK/morph#103
