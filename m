From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview fetch fails: git-lfs
Date: Tue, 25 Jun 2019 14:18:24 +0000
Message-ID: <63740.c505465914@nixpkgs.nixlore.dev>
In-Reply-To: <63740@nixpkgs.nixlore.dev>
References: <63740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63740#issuecomment-505465914
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out this is happening because git-lfs installed /etc/gitconfig on the host system. Removing this fixed it, but this suggests that fetchGit (and git itself) has an impurity by looking at /etc/gitconfig at all. I'll look into that issue.
