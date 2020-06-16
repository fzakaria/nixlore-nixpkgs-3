From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish does not tab complete man pages
Date: Tue, 16 Jun 2020 19:12:29 +0000
Message-ID: <76745.c644960468@nixpkgs.nixlore.dev>
In-Reply-To: <76745@nixpkgs.nixlore.dev>
References: <76745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76745#issuecomment-644960468
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears related to #14472.

Yes, completion for `man` is implemented by calling `apropos`, which needs a manual cache.

PR #86489 adds a NixOS option to generate the caches but it's not enabled by default: it's a bit expensive and they have to be regenerated every time a new package is installed.

We could enable the caches if `programs.fish.enable` is true, what do you think?
