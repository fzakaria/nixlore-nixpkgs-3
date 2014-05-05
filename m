From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oraclejdk7: javaws can't be executed due to loader error
Date: Mon, 05 May 2014 08:58:54 +0000
Message-ID: <2523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2523
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine I have:

$ nix-env -i -A oraclejdk7 --arg config ' { allowUnfree = true ; } '
$ javaws
javaws: javaws: no version information available (required by javaws)
javaws: javaws: no version information available (required by javaws)
javaws: javaws: no version information available (required by javaws)
javaws: symbol lookup error: javaws: undefined symbol: , version

Probably, this is a patchelf related issue

I use 0138b81ed611af3eef82c7f6b52f3b9586c2e3cf as a base for my system's config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2523
