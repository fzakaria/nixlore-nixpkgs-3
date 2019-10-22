From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: enable compiling with musl
Date: Tue, 22 Oct 2019 02:27:31 +0000
Message-ID: <71575.c544782216@nixpkgs.nixlore.dev>
In-Reply-To: <71575@nixpkgs.nixlore.dev>
References: <71575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544782216
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the point of systemd + musl compatibility:

Upstream support for making systemd support building on musl is mixed.

systemd maintainers are mostly of the opinion that they should use glibc functions they consider useful, as opposed to re-implementing them (code duplication) to support other libcs.

I think one could say they consider glibc a more of a "normal library dependency" that provides the functions they want, and not a "minimal portable standard".

On the functions that systemd uses that glibc has and musl does not, the opinions diverge on whether they are are useful or good to have in a libc.

I personally forecast that systemd and musl slowly get together over time, but don't expect that this is very soon, so I think the approach in this PR to disable it for now is exactly the right choice.
