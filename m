From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Tue, 14 Jul 2020 15:27:49 +0000
Message-ID: <68488.c658246486@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-658246486
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `pysaml2` also has trouble with `xmlsec` and does patching:

`pysaml2` only uses the `xmlsec1` binary, so nothing would change there.

> Since this was not caught by the project tests adding a derivation checking if this still works to `passthru.tests` would be a good idea.

The tests seem to only run the `xmlsec1` binary and library loading is made possible by setting `LD_LIBRARY_PATH` in the [Makefile](https://github.com/lsh123/xmlsec/blob/xmlsec-1_2_28/Makefile.am#L78).

Adding a `passthru.tests` check for library loading is a good idea. I'm currently working on such a test.

> so alternately, we could hard-code the absolute path within `xmlSecCryptoDLLibraryConstructFilename`. That might have the benefit that any future changes would complain loudly by breaking tests but it would require us to include the file extension too.

I'm not sure if hardcoding the paths has an advantage over embedding the `lib` path. If the tests can ensure that library loading works, both should fail equally fast on a breaking change.

The benefit of embedding the `lib` path would be that dependent packages can still modify the `search_dir` and load their own libraries instead of the embedded ones.
