From: "crocket" <crocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 01 Nov 2020 14:02:42 +0000
Message-ID: <24346.c720093424@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-720093424
X-GitHub-Login: crocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo downloads dependencies into cache directory before building. Building is done in an offline network namespace.
If build process tries to access network, build fails.
Dependencies are tied to hashes so that they cannot be altered.
So, you are going to get the same input every time.

By the way, I recommend artix linux for people who want a simple linux distribution where you don't have to build.
I may try artix linux with s6 init system because s6 looks interesting.
