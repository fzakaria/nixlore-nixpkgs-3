From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: set default wordlist for look
Date: Thu, 01 Feb 2018 10:10:18 +0000
Message-ID: <34486.r93223972@nixpkgs.nixlore.dev>
In-Reply-To: <34486@nixpkgs.nixlore.dev>
References: <34486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34486#pullrequestreview-93223972
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding a 36MB dependency to a derivation that is present on all NixOS systems with no real benefit is not acceptable IMHO. Additionally, at least, this wrapping should not be done when `minimal` is `true`.

Another option would be to add a module that sets the `WORDLIST` environment variable to `scowl` or a directory in `/run/current-system` that would link all dict directories in `environment.systemPackages` together, similar to shell completions. We could also patch `look` to look there first instead of `/usr`.
