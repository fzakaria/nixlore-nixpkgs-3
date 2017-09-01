From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can a binary that link to hard-code path libraries be wrap/patch to make it able to run?
Date: Fri, 01 Sep 2017 13:42:54 +0000
Message-ID: <28745.c326583336@nixpkgs.nixlore.dev>
In-Reply-To: <28745@nixpkgs.nixlore.dev>
References: <28745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28745#issuecomment-326583336
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to try patching interpreter and rpath but the problem remain, which value to use?.

See comment above: https://github.com/NixOS/nixpkgs/issues/28745#issuecomment-326029479

For rpath, use ```patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ lib1 lib2 ... ]}```.

For inspiration, grep for "patchelf" in nixpkgs.
