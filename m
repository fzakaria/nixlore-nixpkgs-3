From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `javax.smartcardio` in zulu broken due to hardcoded libpcsclite.so path
Date: Tue, 18 Sep 2018 16:27:18 +0000
Message-ID: <46840.c422460011@nixpkgs.nixlore.dev>
In-Reply-To: <46840@nixpkgs.nixlore.dev>
References: <46840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46840#issuecomment-422460011
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patchelf` won't work, as that's Java bytecode within a `*.jar` file - looking into other possibilities you suggested, such as:
- intercepting & diverting `stat()` and `open()` syscalls via a LD_PRELOAD hack
- simply using `LD_LIBRARY_PATH` to point to the correct path (unlikely to work, as it seems it only tests for those hardcoded paths)
