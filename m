From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Mon, 20 Apr 2015 13:51:10 +0000
Message-ID: <7431.c94456360@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94456360
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it more, I see two paths forward:
1. As @gridaphobe suggests, we use the MELPA recipes to build packages directly from the original source repositories.
2. We can mirror the packages. Actually ELPA is well-behaved and keeps old versions, but it's the only one. Because Github has HTTP access to repositories, we could keep the mirrored files in a Git repository. (The packages are distributed as single Elisp files and small tar archives thereof; they are not very large files.) It would be simple to modify elpa2nix to update that repository when it downloads new packages. Each package version already has a unique filename, so we could keep old versions accessible through Github HTTP indefinitely.

The disadvantage to the first approach is that we miss all the ELPA and Marmalade packages; although MELPA is the most comprehensive archive, I think we would still miss about 1000 packages. I was initially against mirroring the packages. Now I think that although mirroring is a little ugly, the coverage gain may be worth it. Mirroring also lets us support our stable releases better: TeXLive has the same problem, and as a result, using TeX on a release branch is a slightly miserable experience.

I would appreciate some feedback here. I have to admit a bias: the first option above requires throwing out most of my efforts on elpa2nix! Am I crazy to consider mirroring the package archives?
