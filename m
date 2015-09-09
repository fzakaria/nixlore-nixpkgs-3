From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 09 Sep 2015 10:18:57 +0000
Message-ID: <287.c138865783@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138865783
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `luatex`: `strace` shows that it tries to run itself... and fails with `-EPERM` (which according to http://man7.org/linux/man-pages/man2/execve.2.html#ERRORS means SUID problem... except we don't have a SUID set nor I have `nosuid` option). `gdb` shows that it's "terminated during startup" which is another thing I've never seen before. I suspect corrupted ELF (maybe `patchelf` or `strip` are the culprits?) but this looks very strange, especially a fail to run itself.
