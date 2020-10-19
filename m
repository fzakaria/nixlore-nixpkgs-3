From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper --add-flags only prepends flags
Date: Mon, 19 Oct 2020 13:54:17 +0000
Message-ID: <85510.c712172727@nixpkgs.nixlore.dev>
In-Reply-To: <85510@nixpkgs.nixlore.dev>
References: <85510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85510#issuecomment-712172727
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  some programs only take into account the first occurrence of an option (e.g., rofi)

This is a somewhat unusual behaviour. Usually a program would validate the options for correctness, so if it only uses the first occurrence then the second identical option should cause a failure to validate. @jluttine I don't know what your use case yet, but from general considerations it seems like it might be not widespread enough to warrant a complicated implementation in the generic `makeWrapper`. This is only my opinion.
