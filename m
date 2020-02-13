From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: Expose build options, enable JIT debug module
Date: Thu, 13 Feb 2020 05:39:32 +0000
Message-ID: <79194.c585560747@nixpkgs.nixlore.dev>
In-Reply-To: <79194@nixpkgs.nixlore.dev>
References: <79194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79194#issuecomment-585560747
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry for delay, I don't think we have to map every option in nix. Like not sure `enableJIT` would be common enough to warrant its own flag ?

There's no real reason *not* to expose all the options, though. They're not likely to change. As for `enableJIT`: running without the JIT compiler makes some debugging scenarios easier.

> Valgrind and Gdb could go under the same flag `Debug`.

Come to think of it, pretty sure the valgrind option won't work as-is, IIRC it needs the valgrind header files to build. I'll have a poke at that later, but it should definitely be separate: the GDB JIT option causes a performance impact (even without GDB hooked up),  and is mainly useful for debugging LuaJIT itself (whereas the valgrind option is potentially useful for debugging leaks in Lua scripts in general, at least insofar as ones that use C libraries).
