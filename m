From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marisa-python: fix build
Date: Fri, 08 Mar 2019 11:17:54 +0000
Message-ID: <57013.c470895016@nixpkgs.nixlore.dev>
In-Reply-To: <57013@nixpkgs.nixlore.dev>
References: <57013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57013#issuecomment-470895016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this package supposed to be compatible with python3?

```
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/joerg/.cache/nix-review/pr-57013/build.nix
error: build of '/nix/store/6bqgikqaxnbmsf9h5prnw44zsqq3awaf-python3.7-marisa-1.3.40.drv' on 'ssh://nix@eve.thalheim.io' failed: builder for '/nix/store/6bqgikqaxnbmsf9h5prnw44zsqq3awaf-python3.7-marisa-1.3.40.drv' failed with exit code 1
builder for '/nix/store/6bqgikqaxnbmsf9h5prnw44zsqq3awaf-python3.7-marisa-1.3.40.drv' failed with exit code 1; last 10 log lines:
  marisa-swig_wrap.cxx:2549:13: note: suggested alternative: ‘PyLong_FromVoidPtr’
         obj = PyCObject_FromVoidPtr(descriptor, NULL);
               ^~~~~~~~~~~~~~~~~~~~~
               PyLong_FromVoidPtr
  marisa-swig_wrap.cxx: At global scope:
  marisa-swig_wrap.cxx:2512:22: warning: ‘swig_empty_runtime_method_table’ defined but not used [-Wunused-variable]
     static PyMethodDef swig_empty_runtime_method_table[] = { {NULL, NULL, 0, NULL} };/* Sentinel */
                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  error: command 'gcc' failed with exit status 1
  builder for '/nix/store/6bqgikqaxnbmsf9h5prnw44zsqq3awaf-python3.7-marisa-1.3.40.drv' failed with exit code 1
cannot build derivation '/nix/store/rb736bdh5v642fv8x9zq4f0f4fqb11q8-env.drv': 1 dependencies couldn't be built
[5 built (1 failed), 18 copied (120.4 MiB), 31.1 MiB DL]
error: build of '/nix/store/rb736bdh5v642fv8x9zq4f0f4fqb11q8-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/57013
1 package failed to build:
python37Packages.marisa
```

Otherwise please use the `disable` attribute to mark it as broken on python3.
