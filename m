From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ZFS improvements
Date: Tue, 04 Nov 2014 18:15:39 +0000
Message-ID: <4807.c61687377@nixpkgs.nixlore.dev>
In-Reply-To: <4807@nixpkgs.nixlore.dev>
References: <4807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4807#issuecomment-61687377
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the following issues as suggested by @wmertens:
- Use `/dev/urandom` instead of `/dev/random`
- Simplify generation of /etc/hostid (no point in using sed) and make big endian and little endian expressions match each other for symmetry

I still don't know if the `isBigEndian` utility function belongs in stdenv, or if it should be defined somewhere else so that stdenv doesn't get rebuilt...
