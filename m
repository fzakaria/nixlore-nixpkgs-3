From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitlab: Fix state directory permissions, clean up initializers directory
Date: Sat, 14 Sep 2019 09:23:13 +0000
Message-ID: <68721.r288314204@nixpkgs.nixlore.dev>
In-Reply-To: <68721@nixpkgs.nixlore.dev>
References: <68721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68721#pullrequestreview-288314204
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have tested that this does not break an upgraded installation. If I link the two ymls to random files, they are replaced correctly. 👍 
However, if the shell secret is owned by a different account than `gitlab`, the start script still fails.
