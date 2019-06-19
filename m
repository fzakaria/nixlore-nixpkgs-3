From: "paulmasson" <paulmasson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath8.6 inotebook cannot load jmol
Date: Wed, 19 Jun 2019 21:41:35 +0000
Message-ID: <62736.c503757429@nixpkgs.nixlore.dev>
In-Reply-To: <62736@nixpkgs.nixlore.dev>
References: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736#issuecomment-503757429
X-GitHub-Login: paulmasson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau that is not the correct behavior. It sounds like the backward incompatibility introduced in `r91` of Three.js. This will be fixed in Sage 8.8 which is due for release in the next couple weeks.

When I wrote the Three.js backend it never occurred to me that distributions would separately download a newer version of the library. One solution is to keep the Sage version up to date, but I'd like to understand why a distribution overrides the Sage default. This is not the first time it's come up and prompted the [ upgrade](https://trac.sagemath.org/ticket/26718) to `r100`.
