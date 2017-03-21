From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran/gcc: simplify & clean up on Darwin
Date: Tue, 21 Mar 2017 22:01:57 +0000
Message-ID: <24152.c288233256@nixpkgs.nixlore.dev>
In-Reply-To: <24152@nixpkgs.nixlore.dev>
References: <24152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24152#issuecomment-288233256
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `csdp` fails to build. This might be related to the changes in this PR.

```
clang -O3 -ansi -Wall -DNOSHORTS -DUSEGETTIME -I../include  csdp.o -L../lib -lsdp -llapack -lblas -lgfortran -lm -o csdp
clang-3.7: warning: argument unused during compilation: '-ansi'
ld: library not found for -lgfortran
```
