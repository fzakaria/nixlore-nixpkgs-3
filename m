From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 12 Apr 2017 18:19:22 +0000
Message-ID: <24844.c293664328@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-293664328
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does ELF even allow this?

http://www.skyfree.org/linux/references/ELF_Format.pdf not a canonical source as far as I can tell, but the "Shared Object Dependencies" section suggests so.

> Another possible issue is if `LD_PRELOAD` and `LD_LIBRARY_PATH` would still work with those binaries.

I don't think `LD_LIBRARY_PATH` would still work for replacing the libraries that would then be linked through absolute pathnames (but is that desirable? The only case where I think it would be useful is the OpenGL drivers). I think `LD_PRELOAD` would (based on the fact that the libraries specified there are the first to be loaded before any others), but again I'm not sure.
