From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber on Darwin
Date: Tue, 28 May 2019 13:32:31 +0000
Message-ID: <35477.c496517903@nixpkgs.nixlore.dev>
In-Reply-To: <35477@nixpkgs.nixlore.dev>
References: <35477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35477#issuecomment-496517903
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl @volth I have 2 solutions for this issue in 2 separate PRs.

(FYI: original problem is described here: https://github.com/NixOS/nixpkgs/issues/35353)

Solution 1: https://github.com/NixOS/nixpkgs/pull/35477 (this PR)
- Create new `builder.sh` file that avoids shebang issue
- New builder disabled by default, enabled only for `pkgs.biber`
- Pro: only rebuild `pkgs.biber`
- Con: code duplication in two builder files

Solution 2: https://github.com/NixOS/nixpkgs/pull/62156
- Modify existing `builder.sh` to accept `doUseWrapper` flag
- Wrapper-based build disabled by default, enabled only for `pkgs.biber`
- Pro: avoid code duplication
- Con: need to rebuild everything, I'm not sure how to test this or verify apart from code review

I believe @veprbl prefers solution 2. I don't mind either way. I'm just keeping solution 1 around for now since it's more practical for people needing `biber` and similar broken Perl packages today.

If either of these solutions gets merged, there remains an open question of whether the shebang hack needs to be removed completely and if so, how to do it safely. Due to limited time I cannot commit to this larger project. However, even if it remains unsolved, merging one of these solutions will allow simple fixes for `ack`, `perlcritic`, `youtube-viewer` and other Perl packages on Darwin.
