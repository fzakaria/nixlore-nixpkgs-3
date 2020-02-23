From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 6.4.10 -> 8.0.2
Date: Sun, 23 Feb 2020 22:19:45 +0000
Message-ID: <80607.c590123123@nixpkgs.nixlore.dev>
In-Reply-To: <80607@nixpkgs.nixlore.dev>
References: <80607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80607#issuecomment-590123123
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@equirosa Ok so this is quite strange. If you checkout [v6.4.11](https://github.com/schollz/croc/releases/tag/v6.4.11) via cli, and navigate to `src/cli/cli.go` the value for version is `Version = "v6.4.10-073569f"`. However, if you find the tag via github releases, and browse code at the commit provided, see [cli/cli.go at v6.4.11](https://github.com/schollz/croc/blob/4c56ec283d0b327a2cd843d0524ccb97ff598580/src/cli/cli.go), the value is `Version = "v6.4.11-bc0841d"`.
If I checkout master and run `git log` I get the following.
```
commit 4c56ec283d0b327a2cd843d0524ccb97ff598580
Author: Zack Scholl <zack.scholl@gmail.com>
Date:   Tue Feb 18 11:28:36 2020 -0800

    bump 6.4.11

commit bc0841d8a13f9ab3bf622ff9e2f86e59e1996f71 (tag: v6.4.11)
Author: Zack Scholl <zack.scholl@gmail.com>
Date:   Tue Feb 18 11:25:02 2020 -0800

    update deps
```
This just seems like a weird git thing. Because everything builds successfully on both operating systems, and we have done some investigation, I say we just merge as is. This shouldn't have a negative effect on others and will probably be fixed in the next release.
