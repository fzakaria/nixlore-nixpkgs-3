From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Mon, 08 Apr 2019 10:23:23 +0000
Message-ID: <56255.c480774472@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-480774472
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only going to speak from an apache point of view because I really don't know much about nginx.

I want this to happen. It becomes even more apparent why this is a great idea after the latest apache CVE that allowed php scripts to escalate as root BUT... on the apache side I have concerns. I'm not aware of any other distro, companies, or large deploys of apache running apache as non root. There are unknowns to this that makes me feel this needs much more thorough testing. It would be nice if a test plan was put in place and people who could adequately test it volunteered to run the module in test then production fora while. Simply merging a change of this magnitude (again, speaking apache, not sure if nginx is the same) without real world testing is scary to me.
