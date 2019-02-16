From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Sat, 16 Feb 2019 19:16:12 +0000
Message-ID: <55886.c464374135@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-464374135
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are usually fixable by just setting priority values. coreutils should probably have a lower priority as they are usually cross platform but not as many supported features.

The getconf and getent are interesting because they are actually symlinks to glibc. But we might as well make unixtools lower priority as well.
