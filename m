From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [gmp] Fix shared windows cross compilation
Date: Thu, 17 Oct 2019 14:55:45 +0000
Message-ID: <68400.c543214126@nixpkgs.nixlore.dev>
In-Reply-To: <68400@nixpkgs.nixlore.dev>
References: <68400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68400#issuecomment-543214126
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer this is more some peculiarity about how to properly build shared amp libraries on mingw. (See https://gmplib.org/manual/Notes-for-Particular-Systems.html)

I'm not saying the build doesn't work per-se. I'm just saying that we don't build proper `.dlls` when we claim we do, as `gmp` requires `--disable-static --enable-shared` to be set to be put into `.dll` building mode.
