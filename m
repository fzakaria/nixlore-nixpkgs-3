From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.busybox no longer builds
Date: Fri, 14 Dec 2018 16:31:35 +0000
Message-ID: <52074.c447378231@nixpkgs.nixlore.dev>
In-Reply-To: <52074@nixpkgs.nixlore.dev>
References: <52074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52074#issuecomment-447378231
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah what's happening is that the musl hacks get in the way of an actual musl build. I think the solution is just to remove the musl hacks and use `pkgsStatic.busybox` whenever this is needed.
