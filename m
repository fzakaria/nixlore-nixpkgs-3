From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valgrind: fix shebang in outputs
Date: Sat, 31 Aug 2019 17:29:41 +0000
Message-ID: <67548.c526850345@nixpkgs.nixlore.dev>
In-Reply-To: <67548@nixpkgs.nixlore.dev>
References: <67548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67548#issuecomment-526850345
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems Perl is only required during run-time, and is now removed from `nativeBuildInputs`.

BTW: I found some absolute paths like `/usr/*lib*`, `/*lib*/` and `/*libc-2.27*.so` in `result/lib/valgrind/default.supp` not getting substituted [in `postInstall`](https://github.com/NixOS/nixpkgs/pull/67548/commits/3db523e09e9874c16d5534e78d4cf7d9e119ab84#diff-df9f6a8d19207122112c116082d61477R60). I'm not quite sure whether it is expected. Help? @eelco
