From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 2.0.0 -> 2.0.1 (fixes vagrant with virtualbox 5.2)
Date: Fri, 17 Nov 2017 12:22:17 +0000
Message-ID: <31768.c345230156@nixpkgs.nixlore.dev>
In-Reply-To: <31768@nixpkgs.nixlore.dev>
References: <31768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31768#issuecomment-345230156
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @andir, a couple things:

1. if you rebase this branch to master, it'll definitely fail. the piping of stderr to /dev/null isn't going to help people figure this out, so I'll remove that.
2. The failure is because master fails to evaluate packages: https://github.com/NixOS/nixpkgs/pull/31626 and yours is based on master. Orivej is sending a patch for this right now. When that happens, we'll rerun the checks for this branch.
