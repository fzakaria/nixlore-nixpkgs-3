From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.nix is not building
Date: Tue, 14 May 2019 18:27:39 +0000
Message-ID: <56106.c492354548@nixpkgs.nixlore.dev>
In-Reply-To: <56106@nixpkgs.nixlore.dev>
References: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-492354548
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also hit this in this package with:

```
[100%] Linking C executable aws-c-common-tests
/nix/store/ljx5sayk6w0bpd1ahcf0rm5fj55cqafd-binutils-2.31.1/bin/ld: CMakeFiles/aws-c-common-tests.dir/array_list_test.c.o: in function `s_print_stack_trace':
array_list_test.c:(.text+0xeb): undefined reference to `backtrace'
/nix/store/ljx5sayk6w0bpd1ahcf0rm5fj55cqafd-binutils-2.31.1/bin/ld: array_list_test.c:(.text+0xf7): undefined reference to `backtrace_symbols'
```

I think the relevant check involved is: https://github.com/awslabs/aws-c-common/blob/6b83e4b12c7b4c979b5af16cfc668944128f94bb/cmake/AwsFeatureTests.cmake#L47

Other projects have similar problems:

* https://github.com/monero-project/monero/issues/2030
* https://github.com/zuhd-org/easyloggingpp/issues/540

On some other Github project's issue tracker somebody also check that the autoconf macro for checking linking should be used instead of the one for compiling. I don't quite understand that though, why would a header declare something that doesn't actually exist in the library?
