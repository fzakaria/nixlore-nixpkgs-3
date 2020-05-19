From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Tue, 19 May 2020 17:31:33 +0000
Message-ID: <77026.c630967797@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-630967797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try running it with `LD_DEBUG=all`, it outputs additional debugging info about shared libraries.
The issue is probably related to SteamLink loading the libraries in `$out/lib` and `$out/bin/Qt-5.14.1/lib`.
We should really only be using libraries from nixpkgs to prevent version mismatches, I only added them to rpath for testing purposes.
