From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 09 Feb 2025 18:30:09 +0000
Message-ID: <61575.c2646471300@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2646471300
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because I need `.a`s for linking Haskell exes statically, but `.so` files for executing TemplateHaskell.

Is this still true? IIRC, TemplateHaskell also works with static libs (by now).

> `pkgsSharedStatic` would seem to be good to have to allow building static binaries against libraries like `libpq`, which seems quite hard to get to work in a purely static environment since its build system isn't prepared for that

We now have `libpq`, which builds fine in `pkgsStatic`. And `postgresql` also builds (some-what, see below) fine.

How much reason is there to still do $subject?

---

I do have some other observation to make as well: Some programs need the ability to load "shared modules" (plugins, extensions, ..) at run-time. Those are not strictly the same as "shared libraries", I would say. For me the difference is along the lines of:
- A single shared library is consumed by multiple different binaries linking to it.
- Multiple shared modules are consumed by the same binary at run-time. 

For example, `pkgsStatic.postgresql` builds fine right now. But it doesn't result in a fully static executable:

```
$ ldd /nix/store/njnw6ya8dhps3vbj1i61qi4afgba6z0a-postgresql-static-x86_64-unknown-linux-musl-17.2/bin/postgres
	linux-vdso.so.1 (0x0000738c8c4f5000)
	libc.so => /nix/store/xan15kw4wmvgmbx5dvmf7gqbcxqdmz9i-musl-static-x86_64-unknown-linux-musl-1.2.5/lib/libc.so (0x0000738c8c430000)
```

It's dynamically linked to `libc.so`, because if it wasn't, it couldn't load shared modules at runtime. For example `.../lib/plpgsql.so` as a module providing PLpgSQL etc. - there are plenty of those.

Still, all the external dependencies like `zlib` & Co are statically linked to.

Now the main question is: Do we consider this as "broken, we didn't achieve our goal of fully static, yet" or is this actually generally OK for `pkgsStatic`?

For me, I think it's OK. When I think about building `pkgsStatic.postgresql` and potentially using it for something... I would do so to build a really small docker image with `postgres` inside. I'd still be fine if that was not a single binary only, but would bring other files as well. I would just not want it to pull in all the dependencies of a dynamically linked version. Also, a statically compiled postgres could potentially be faster at run-time.

---

Edit: There are other aspects about `pkgsStatic.postgresql`, which are still not 100% correct, even with the above. There is still a `libpq.so` built and used internally by `psql` & Co. That's due to deficiencies in PostgreSQL's build system. Maybe we can fix that in the future.
