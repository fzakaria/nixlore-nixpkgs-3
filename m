From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Wed, 03 Apr 2019 17:19:36 +0000
Message-ID: <51842.c479580970@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-479580970
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting an issue relating to this change. Before this change, `bundler` was made available in the output, while after the change it doesn't. It seems related to how the bundled gems (`site_ruby`) stuff is now in probably erroneously nested subpaths of the output. See the following diff of the outputs with the commit, and with it reverted.

 * https://gist.github.com/aff578283e627b5befcadee5cf909cb6

Though, I'm unsure whether this is really an issue or not, but it breaks what was previousy working, and (while quite late) the backport to 18.09 changes its behaviour compared to the branch off point.

Should `bundle` have been available there? Does it make sense when the globally available bundler might not be using the same ruby as a specific one? (Though other than closure size issues, not sure it's an issue.)

Though, one thing is clear, this breaks assumptions between 18.03 and 18.09 and apparently broke an assumption between the release of 18.09 and now :/.
