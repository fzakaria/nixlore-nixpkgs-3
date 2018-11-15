From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Thu, 15 Nov 2018 19:50:14 +0000
Message-ID: <49721.c439167998@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-439167998
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 thanks for checking and catching that. I am fixing the error right now. It had to do with me rebasing with a recent commit that changed `prompt_toolkit` https://github.com/NixOS/nixpkgs/pull/49853.

I often resort to `nix-build <path-to-nixpkgs> -A python36Packages.jupyter --option sandbox true` for each package which can miss things. Is their an easier way to test out all my changes in a PR? E.g. test all `python<version>Packages.<package>` at once. I would really appreciate learning a better approach
