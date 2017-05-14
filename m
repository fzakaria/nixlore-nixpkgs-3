From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 13:53:57 +0000
Message-ID: <25763.c301314963@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301314963
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also «fakeld» path, we don't need `ld` to work, just to search for libraries in LD_LIBRARY_PATH, which can be implemented by a small shell script.

@7c6f434c I am not quite sure what exactly you have in mind, but the Python docs for `find_library` say that it should work in the same way as "the linker on the system" -- which Python implements by using the real linker of the system. For example, it will return `find_library('c') == "libc.so.6"`, which (I guess) a small shell script wouldn't do.
