From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Wed, 23 May 2018 19:54:45 +0000
Message-ID: <40585.c391475657@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-391475657
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok well, since luajit (which my software compiles into the executable) depends on glibc and was compiled against a certain path and version, that libc would be in memory when I run my executable. 

Since there is an ffi mechanism in luajit and in this case I dynamically load libsystemd into my program I believe the issue for me was that an older libc was already loaded before ffi came along and loaded libsystemd which then looked at some version constant of libc (I presume from the error) and determined that it didn't like the libc version already used by my executable, so it refused to continue.

I may be wrong here ofc it's just that when I rebuilt my custom package it solved the problem.

The spec does sound like this may be the issue: http://pubs.opengroup.org/onlinepubs/9699919799/functions/dlopen.html
