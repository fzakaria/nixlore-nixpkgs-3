From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scilab-bin plot() function fails with Java Exception
Date: Fri, 06 Nov 2020 12:02:58 +0000
Message-ID: <51173.c723044947@nixpkgs.nixlore.dev>
In-Reply-To: <51173@nixpkgs.nixlore.dev>
References: <51173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51173#issuecomment-723044947
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under Ubuntu i could work around a similar issue by setting either `LIBGL_ALWAYS_SOFTWARE=1` or `MESA_GL_VERSION_OVERRIDE=3.0`:
```console
$ LIBGL_ALWAYS_SOFTWARE=1 scilab
```
and
```console
$ MESA_GL_VERSION_OVERRIDE=3.0 scilab
```
both worked (the first one disabled hardware acceleration, i suppose).

I cannot test this on NixOS because `scilab-bin` is currently broken: #70319.
