From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Wed, 21 Aug 2019 16:51:35 +0000
Message-ID: <67115.c523547880@nixpkgs.nixlore.dev>
In-Reply-To: <67115@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#issuecomment-523547880
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `./result/bin/postman: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory`

I'm not sure given the information, you can use `ldd` on a .so or elf to see where it did or didn't a given link. You may want to try `dontPatchELF = true;`, this will prevent the default phases from trying to reset rpath.

> Furthermore, is breaking the default patching even a concern with binary packages like this?

I find that most pre-built binaries are usually patched in this way :(.
