From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Wed, 27 Sep 2017 14:23:16 +0000
Message-ID: <29064.c332537879@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-332537879
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth asking the glibc people if they'd be willing to have an option like `${glibc}/lib/ld-linux.so.2 --preload` implemented in the dynamic linker similar to the `--library-path` option they have. Then instead of adding an environment variable, `makeWrapper` could prefix the command with an explicit call to the linker.

(I don't know offhand if this would break other things by e.g. affecting `argv[0]` or `/proc/self/exe`...)
