From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Sat, 26 May 2018 10:16:22 +0000
Message-ID: <40585.c392251790@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-392251790
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnae I'm still skeptical if what you're thinking about is related to the problem we're facing. Every process has its own virtual address space so calls to `dlopen()` shouldn't interfere with each other if they're from two different processes.
It is possible that long-running processes that use dlopen more than once, and the library changes within the current LD_LIBRARY_PATH, there will be issues similar to what you describe. But this case is also not possible on NixOS since every executable is wrapped to use a read-only LD_LIBRARY_PATH.
