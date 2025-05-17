From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sat, 17 May 2025 13:03:38 +0000
Message-ID: <61575.c2888376280@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2888376280
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me this is a clear bug. It's not called pkgsSmallForDockerImages. The shared module case I think is less clear, but so far the approach we've taken is to not support it.

Uhm, this **is** the shared module case. To be able to load those shared modules, you need to link against `libc.so`. At least for musl, because IIRC, `dlopen` will be a non-functional stub in a static binary.

If the intent is to not support it, then we should just flat out delete `libc.so` in the musl package for `pkgsStatic`. Then all of that will fail loudly. But it has been there... forever, I think. So this makes me believe this might actually be intended?
