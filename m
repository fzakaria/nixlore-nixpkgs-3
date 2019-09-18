From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Wed, 18 Sep 2019 17:34:59 +0000
Message-ID: <69037.c532787819@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-532787819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar is the one who fixed up this package properly and got it merged, so pinging him/her.
Anyway, from what I can see lutris is calling `/usr/bin/ldconfig` directly, and that is likely the core of the problem.
Perhaps we need to patch the source for now and submit an upstream PR?
I vaguely remember having a similar problem before with this program and hard coded path calls.
