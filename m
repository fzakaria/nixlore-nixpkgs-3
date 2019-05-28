From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running latest TextAdept gives "seg fault".
Date: Tue, 28 May 2019 18:57:33 +0000
Message-ID: <60299.c496644931@nixpkgs.nixlore.dev>
In-Reply-To: <60299@nixpkgs.nixlore.dev>
References: <60299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60299#issuecomment-496644931
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And about the nightly — I think the library directories have to be added to `LD_LIBRARY_PATH` environment  variable, and you might need to use `patchelf` to set the binary interpreter which is not in `/lib/ld-linux.*` but inside `glibc` in case of NixOS.
