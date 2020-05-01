From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git man page references files that do not exist
Date: Fri, 01 May 2020 22:39:17 +0000
Message-ID: <86022.c622596508@nixpkgs.nixlore.dev>
In-Reply-To: <86022@nixpkgs.nixlore.dev>
References: <86022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86022#issuecomment-622596508
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not the maintainer, but from the peanut gallery: wouldn't replacing the file: urls with http: urls increase the complexity of this expression, increasing the maintenance burden in nixpkgs?

If I remember right, there's already an option for git in nixpkgs to disable building the documentation altogether. Wouldn't it be simpler to just say you either get all the documentation (man pages + html) or none? If the upstream man pages have the (relative) local html paths baked-in, then it seems to me upstream is making the assumption that they come as a package deal, and I'm not sure it's good to break upstream assumptions without good reason.

To me, at least, it also conceptually makes sense to include the offline html documentation for people who've requested the offline man documentation, though admittedly my expectation of having a man page is somewhat stronger than my expectation of being able to browse the html documentation offline.
