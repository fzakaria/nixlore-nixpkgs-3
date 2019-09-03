From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 03 Sep 2019 19:13:45 +0000
Message-ID: <68014.c527598929@nixpkgs.nixlore.dev>
In-Reply-To: <68014@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#issuecomment-527598929
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tests are failing because of:
```
51/51 Test #51: test_api ......................................***Failed    0.00 sec
/build/source/build/tests/gtests/api/test_api: error while loading shared libraries: libmkldnn.so.1: cannot open shared object file: No such file or directory
```
We just need the tests to link against the shared library that gets produced.
