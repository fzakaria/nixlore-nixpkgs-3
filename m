From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Mon, 17 Feb 2014 18:52:33 +0000
Message-ID: <1187.c35312269@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-35312269
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased and added a few more changes and fixes, most importantly:
- Added a new `stdenv.needsPax` function, which currently returns the same as `stdenv.isLinux`
- Added a `paxmark` function to reduce duplicate code
- Fixed the haskell compiler to mark stacks as non-executable

One significant problem is that under PaX/grsecurity, mesa needs to use a readonly text segment for libGL, however, it looks like it causes a slight performance degradation.
Therefore, I've only enabled it if `config.grsecurity` is `true`, but this causes mesa and everything dependant on mesa (such as everything dependant on X, perhaps?) to be recompiled if you enable `config.grsecurity`... I'm not sure what's the best way to handle this, though...

I'm still in the process of testing these changes, but I've updated the pull request now because it seems that @thoughtpolice is also working on grsecurity and I want to spare him from again duplicating work that I've already done... :-)
