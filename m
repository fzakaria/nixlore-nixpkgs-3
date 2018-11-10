From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 01:16:51 +0000
Message-ID: <44076.c437543969@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#issuecomment-437543969
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko saga continues, I bumped to 1.9.0 release, added patch for that comma thingy plus some fs promises that were only recently added in node version 10.7.0 (and are experimental). It compiles in nodejs 8 (the current nodejs version on nixpkgs) and all later versions, if you are testing this on a node version lower than 8, then I can only cross fingers that it will compile and run (are we supposed to support so old node versions anyway?).

I had to prevent strip, this is an issue from the binary bundler and npm package `nexe`, the solution not to prevent to strip is way to hacky. I won't have much time to look into this in next weeks, so I hope this gets finally accepted.
