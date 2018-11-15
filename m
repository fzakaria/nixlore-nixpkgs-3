From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Thu, 15 Nov 2018 13:21:57 +0000
Message-ID: <41189.c439037928@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-439037928
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest problem the extension still had was that it did extensive diagnostic logging, filling up the journal. After many attempts* to silence it, I finally managed a solution that is simple yet effective, by preloading a library with a noop `syslog` function, it will stop logging.

*) redirecting stdout/stderr, checking for command line arguments, modifying the JS source code, `LD_PRELOAD` a customized `connect`, using `unshare --mount` to modify the log path, using GDB to close/modify file descriptors to the log, writing a UNIX socket filter (that one actually worked, but you lose the PID of what is let through to the journal)

https://gist.github.com/ottidmes/9360fc1f0fbd8443506b45c2149388a9
