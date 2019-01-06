From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Sun, 06 Jan 2019 08:43:24 +0000
Message-ID: <53440.c451725282@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-451725282
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suppose we are running tests in a cross build with wine.

Aside from indeed using an emulator during `checkPhase`, I don't see any way of running the tests in a cross build. In that case, all test dependencies, except the emulator (`wine`), would indeed be `buildInputs`.

> and do `PATH=$HOST_PATH:$PATH` to make sure the binaries can be run.

This should be done in the `stdenv` then for the non-cross case, because this is not just the case with Python. How do we do something like this, for just the `checkPhase`, without defining it in the `checkPhase`?

--- Edit

A bit more about the emulator and `buildInputs`. If we agree we always need an emulator for testing, then in the non-cross case our emulator is simply `x: x`. Thinking of it like that we can keep `checkInputs` as it is, and would have to define our emulator (`nativeCheckInputs`) that executes the `checkPhase`.
