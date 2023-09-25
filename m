From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Mon, 25 Sep 2023 07:51:22 +0000
Message-ID: <8567.c1733108676@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1733108676
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing a similar situation in Mr. Chef and [I solved it](https://gitlab.com/moduon/mrchef/-/blob/435d2f95b57750529b10701d600ce2878c403150/nix/builder.py#L60-69) by using a combination of [`--git-dir`](https://git-scm.com/docs/git#Documentation/git.txt---git-dirltpathgt) and [`--work-tree`](https://git-scm.com/docs/git#Documentation/git.txt---work-treeltpathgt).

This way, you can download sources without variable vcs info and produce ouptuts without that info too. You just have to mock the unpack phase to leave all non-reproducible git files outside of `$out`.

How to mock it, depends on the way you unpack in the real world. If you want to replace git submodules by Mr. Chef, it's all done for you already, and you get extra features.
