From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gogs: allow git operations over ssh
Date: Thu, 29 Mar 2018 23:12:27 +0000
Message-ID: <38065.c377400090@nixpkgs.nixlore.dev>
In-Reply-To: <38065@nixpkgs.nixlore.dev>
References: <38065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38065#issuecomment-377400090
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context added to the commit message, thanks :)

About gitea, I unfortunately have absolutely no idea, but when looking for it I came upon https://github.com/NixOS/nixpkgs/commit/fa76c9a38554731933d53a41e741266f43f617d0 , last commit to gitea. This PR doesn't in addition add the `useDefaultShell` (because gogs already enforces bash), and doesn't add the additional configuration options (mostly because I'm currently in a time-constrained state and this is enough to get things working, so it's already better than before).

Also, given how similar the two modules look to me (gitea looks like almost a copy-paste of gogs, with “gogs” changed to “gitea” and a few added options, mostly postgresql and ), I'm thinking it'd be better to delete one of the two (likely gitea, as it wasn't there in 17.09) before 18.03 stable, and merge the two modules together, so that we don't have to fix twice the same bugs? poke @disassembler as you introduced the gitea module.
