From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: jdk: make it point to latest version
Date: Mon, 01 Jun 2020 06:33:14 +0000
Message-ID: <88714.c636640032@nixpkgs.nixlore.dev>
In-Reply-To: <88714@nixpkgs.nixlore.dev>
References: <88714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88714#issuecomment-636640032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking that perhaps, it'll be better to make `jdk` point to the latest `openjdk`, but write a script that will make every derivation that has `jdk` in it's arguments, use `jdk8` explicitly. This way, the PR will be tagged as `0: rebuild-linux` and so it'll be still easy enough to merge this.
