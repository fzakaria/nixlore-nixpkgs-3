From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SHENZHEN I/O on Steam
Date: Tue, 13 Dec 2016 10:45:34 +0000
Message-ID: <21109.c266706322@nixpkgs.nixlore.dev>
In-Reply-To: <21109@nixpkgs.nixlore.dev>
References: <21109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21109#issuecomment-266706322
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently thought about using `ld.so.cache` instead of `LD_LIBRARY_PATH`. It solves those problems and also speeds things up, but there is one thing which breaks the idea: we can't do nested `ld.so.cache`. That is, Steam FHS would have its own `ld.so.cache`, and host NixOS would have its own (with `/run/opengl-driver/lib`), and we can't simply combine them somehow -- the only way from what I see is to run `ldconfig` at _every_ start of FHS env (which seems hacky and slow to me).

Also I've thought of adding support for `NIX_LD_LIBRARY_PATH` to Glibc. Unfortunately, the code is... not so easy I hoped it to be. I took a look long ago so the details are hazy but we can't just add `add_library_path("NIX_LD_LIBRARY_PATH")` somewhere and be done.
