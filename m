From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 23 May 2020 07:51:03 +0000
Message-ID: <86954.c633003072@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-633003072
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either we can try and fix the regex ourselves

I don't think this can be fixed by filtering the list by filename. A `*.so` file is an input for GNU ld which might be a shared library, symlink to a shared library, or a linker script as seen here. `ld` is now reporting all files and revealing the presence of the linker script. It's likely sufficient to return the first thing that's actually a shared library, but I don't see a way to do that without opening each file and inspecting the contents. An easy way would be to go through the list and return the first one that returns a value from `_get_soname`.
