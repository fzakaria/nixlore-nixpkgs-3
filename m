From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Racket package improvements
Date: Mon, 25 Jan 2016 17:50:20 +0000
Message-ID: <12611.c174601170@nixpkgs.nixlore.dev>
In-Reply-To: <12611@nixpkgs.nixlore.dev>
References: <12611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12611#issuecomment-174601170
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one of the potential problems is that there is no support for automatically updating URLs and hashes, so `-nightly` will only be as recent as your last PR (and thus making the concept of "nightly" a bit misleading for the user).  

Like other distros, it's fairly common for packages in nixpkgs be actual "stable"/versioned releases.   Usually development or git revisions of packages are only used when there isn't such a version available (except in cases of security patches and critical bug-fixes).

On the other hand, you can always automate and self-publish your own nightly expressions, allowing other people to use them, while eliminating some of the concerns about needing to constantly update the expression in the main nixpkgs tree.
