From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing __sincos header on macOS
Date: Fri, 17 Nov 2017 14:38:06 +0000
Message-ID: <31725.c345260713@nixpkgs.nixlore.dev>
In-Reply-To: <31725@nixpkgs.nixlore.dev>
References: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725#issuecomment-345260713
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the `cstddef` thing, I'm pretty sure it's in libc++, which should get pulled into our c++ compiler automatically when needed. I occasionally see things like this when people assume they can call the C (not C++) compiler and get c++ headers. Maybe set `NIX_DEBUG=1` and see what it's actually invoking that loses the header?
