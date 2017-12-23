From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sat, 23 Dec 2017 19:57:39 +0000
Message-ID: <5071.c353745044@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-353745044
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow me to retract my previous comment. After some hair-pulling, and a lot of debugging, it turned out to be a kernel issue -- to wit, the GPU driver was subtly broken on 4.9 in a way that let X fall back to pure 2D output. Wayland, of course, depends on OpenGL being available.

Some of it may still be applicable, but I'll sort that out by way of PRs instead.
