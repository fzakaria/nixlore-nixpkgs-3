From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Wed, 18 Oct 2017 15:40:20 +0000
Message-ID: <30399.c337634041@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-337634041
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti:

* Your example assumes that `nixpkgs` is on the `NIX_PATH`.  The bootstrap that @taktoa wrote works even with an empty or malformed `NIX_PATH`
* I believe you want to use `fetchFromGitHub` instead of `fetchgit` because `fetchFromGitHub` is faster
    * `fetchFromGitHub` takes advantage of the fact that GitHub's API lets you download a tarball for a specific revision instead of cloning a repository
* Even if you use `fetchFromGitHub` you assume that it will never change
    * We wrote this bootstrap derivation with the assumption that the builtins and builtin-paths would be more stable and forward-compatible than `fetchFromGitHub`
