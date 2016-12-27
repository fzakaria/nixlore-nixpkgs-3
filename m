From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Tue, 27 Dec 2016 06:33:55 +0000
Message-ID: <21416.c269277364@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269277364
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's definitely failing at the [`os::execvpe` call](https://github.com/apache/mesos/blob/a44b077ea0df54b77f05550979e1e97f39b15873/3rdparty/libprocess/include/process/posix/subprocess.hpp#L212), and I presume the abort is due to the following `ABORT` (the message doesn't show up in the logs because stdout/stderr have been redirected). I'll see what `errno` is and see if I can figure out what's going on.
