From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Tue, 15 Jan 2019 08:00:13 +0000
Message-ID: <53440.c454299422@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-454299422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> This signicantly improves the situation of Python packages when enabling strictDeps.

> Why?

Otherwise we would have to split everywhere the test runner (and possibly others) from other test dependencies, and we already have hundreds of expressions already using this. Also, unless we introduce a `nativeCheckInputs` this will be really confusing.

--- edit

`strictDeps` separates `nativeBuildInputs` from `buildInputs`. You cannot run an executable during a build unless it is in `nativeBuildInputs`. To support cross-compilation, I am enabling this setting in `buildPythonPackage` as a first step.
