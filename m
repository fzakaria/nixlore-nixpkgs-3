From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 25 May 2025 14:42:27 +0000
Message-ID: <61575.c2907866170@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2907866170
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already the case for darwin, because it links to the OS' libc or so. Not fully static, ever.

Yeah, on Darwin the choice AIUI is either we do that or no pkgsStatic at all. Doesn't mean it should bind us on platforms where we can have full static executables.

> What about something like `pkgsStatic.python3`? The `python3` binary is statically linked - but what about its standard library, which is part of the package as `.py` / `.pyc` files? Those are loaded dynamically at run-time.

Well yeah, pkgsStatic is about linking, not about more general executable portability.

---

Your criteria do match my expectations.
