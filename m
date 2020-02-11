From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-repo-updater: remotes cannot be fetched if the server requires GSSAPI authentication
Date: Tue, 11 Feb 2020 20:49:22 +0000
Message-ID: <69428.c584844332@nixpkgs.nixlore.dev>
In-Reply-To: <69428@nixpkgs.nixlore.dev>
References: <69428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69428#issuecomment-584844332
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same issue as #58132: git-repo-updater is being built with a version of OpenSSH that doesn’t support GSSAPI, but GSSAPI is needed to talk to the server in question. Since I’m on a non-NixOS Linux, I worked around the issue by adding

    export GIT_SSH=/path/to/good/ssh

to my shell’s startup file, where /path/to/good/ssh is a non-Nix-provided SSH binary that does include GSSAPI support. This makes things work both for git-repo-updater and for Git itself.

**Edit:** I’m not sure that GSSAPI was actually the problem, but using a different SSH binary changed *something* that made this start working for me.
