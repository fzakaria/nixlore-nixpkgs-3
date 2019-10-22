From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: enable compiling with musl
Date: Tue, 22 Oct 2019 02:30:39 +0000
Message-ID: <71575.c544782754@nixpkgs.nixlore.dev>
In-Reply-To: <71575@nixpkgs.nixlore.dev>
References: <71575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544782754
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Another request across your 4 PRs (not a blocker but a nice-to-have):

Could you make `enableSystemd ? (stdenv.isLinux && !stdenv.hostPlatform.isMusl)` a _parameter_ (top-level argument) of each package?

That would allow us to easily turn off systemd deps even when using glibc, which would be convenient to quickly check whether things are fine with glibc in situations where the musl builds are broken. It would also be in line with how other packages are written.
