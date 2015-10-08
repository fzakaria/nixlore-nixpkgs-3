From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite `fetchgitLocal`
Date: Thu, 08 Oct 2015 16:41:44 +0000
Message-ID: <10176.c146615148@nixpkgs.nixlore.dev>
In-Reply-To: <10176@nixpkgs.nixlore.dev>
References: <10176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10176#issuecomment-146615148
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Also, this could be rewritten with a `src = ./.` to copy the entire git repo, and then extract the correct directory, which I suppose is the conventional way of doing such things today. But that would be much inferior. First of all, since the git repo contains all the history, it can be be indefinitely bigger than the working copy. Second of all, the hash then tracks a bunch of irrelevant other state and thus one gets many more spurious rebuilds.
