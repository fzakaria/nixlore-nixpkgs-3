From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boo language fails to build on HEAD
Date: Mon, 09 Jan 2017 05:56:55 +0000
Message-ID: <16528.c271215508@nixpkgs.nixlore.dev>
In-Reply-To: <16528@nixpkgs.nixlore.dev>
References: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528#issuecomment-271215508
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like we should
 1. switch to `mono46` by default
 2. see what breaks
 3. (optionally) file bugs upstream if we can't fix the breakage (i.e. the apps are incompatible with Mono 4.6)

An intermediate step might be to upgrade to `mono44` by default if it breaks fewer apps. 

Doesn't everyone love it when language runtimes don't use semantic versioning? 😅 

@cumber If you'd like to contribute without necessarily breaking off more than you can chew, you can just try and fix a single package that breaks with the upgrade to `mono46`.
