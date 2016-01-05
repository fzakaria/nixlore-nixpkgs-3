From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Tue, 05 Jan 2016 19:03:00 +0000
Message-ID: <5331.c169098672@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-169098672
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Does it work in your system?

As I instected the viability some time ago, I found some nixpkgs modules explicitly build array environment variables by concatenating with `:`s, I think `NIX_PATH` does it that way. afaik `fish` automatically converts only some few explicit envvars to fish-arrays, e.g. `PATH`.
I suspect those explicit string concatenations need to be abstracted for POSIX-like shells and fish-like shells first.
