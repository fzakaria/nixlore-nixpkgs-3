From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Thu, 19 Dec 2019 04:26:11 +0000
Message-ID: <73406.c567326698@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#issuecomment-567326698
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your package might be private, but the dependencies should be public (unless go implemented private repo references that I'm unaware of (I don't mess much with go)). just use builtins.fetchGit on the `src` of your private go package, instead of editing how all go packages are built
