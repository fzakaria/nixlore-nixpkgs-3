From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Sat, 11 Apr 2015 08:05:45 +0000
Message-ID: <7307.c91793333@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-91793333
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed this was expected to work, because I saw [this patch](https://github.com/NixOS/nixpkgs/blob/ab1c1773e2f8b05701732bdddb0f6602c19e9592/pkgs/tools/misc/file/python.patch). But now I looked around nixpkgs and seems that everyone else is patching `find_library` calls with fixed paths.

I also reread the docs and noticed, it says that `find_library` returns just the library _file name_, not the _path_ on Linux (unlike other OS). So, hm, probably the question is then that the loader has to be patched…
