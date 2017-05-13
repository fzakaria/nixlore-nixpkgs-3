From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5.qtbase` build failure on darwin
Date: Sat, 13 May 2017 10:33:07 +0000
Message-ID: <25723.c301239784@nixpkgs.nixlore.dev>
In-Reply-To: <25723@nixpkgs.nixlore.dev>
References: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723#issuecomment-301239784
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i evaluated the code of our stdenv libc++ and it uses the same include_next hack like gcc/stdlibc++. This hack protects c++ userland programmers from masking issues when they use either `<cmath>` or `<math.h>` in their code to default on the headers of libc++ and not on the system header of their os'es c-library `math.h`. Thus, the solution of qt5.qtbase should be to keep an eye on the qmake build system not to falsely include the system header `math.h` before libc++ is included.
