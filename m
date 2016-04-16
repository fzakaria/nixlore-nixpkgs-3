From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [RFC/WIP] multiple-outputs: Change the order of outputs to have binaries in the primary output
Date: Sat, 16 Apr 2016 22:55:51 +0000
Message-ID: <14766.c210920731@nixpkgs.nixlore.dev>
In-Reply-To: <14766@nixpkgs.nixlore.dev>
References: <14766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14766#issuecomment-210920731
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general idea here looks good to me. The changes to `multiple-outputs.sh` look good (particularly with respect to the defaulting of `$propagaterOutput`), and the exception for output order for glibc seems reasonable given how pervasive the current typical use case is. Hopefully this will make things a little easier on newcomers; it could be my own bias from my familiarity with the old status quo, but I think `"${foo}/bin/foo"` and `"${foo.dev}/include"` is more intuitive than `"${foo.bin}/bin/foo"` and `"${foo}/include"`.

:+1:
