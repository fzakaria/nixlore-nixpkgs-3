From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: salt
Date: Thu, 22 Dec 2016 10:38:40 +0000
Message-ID: <20458.c268772841@nixpkgs.nixlore.dev>
In-Reply-To: <20458@nixpkgs.nixlore.dev>
References: <20458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20458#issuecomment-268772841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanimahesh it might help if you use gdb to generate a stacktrace of the coredump:

```
$ ulimit -c unlimited
$ salt
$ gdb $(which salt) core*
gdb> backtrace
```
