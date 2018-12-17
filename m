From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.1 -> 1.0.0
Date: Mon, 17 Dec 2018 14:24:26 +0000
Message-ID: <52437.c447863247@nixpkgs.nixlore.dev>
In-Reply-To: <52437@nixpkgs.nixlore.dev>
References: <52437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-447863247
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc maintainer @teh - maybe you can help figure out what is up with `cpp_extensions` test?

The exact error is:
```
Traceback (most recent call last):
  File "test_cpp_extensions.py", line 11, in <module>
    import torch_test_cpp_extension.cpp as cpp_extension
ImportError: /build/source/test/cpp_extensions/install/nix/store/yxiqcxi4ml1k7v7yxsfcwarji2w551bc-python3-3.7.1/lib/python3.7/site-packages/torch_test_cpp_extension/cpp.cpython-37m-x86_64-linux-gnu.so: undefined symbol: _ZN3c105ErrorC1ENS_14SourceLocationERKSs
Traceback (most recent call last):
  File "test/run_test.py", line 431, in <module>
    main()
  File "test/run_test.py", line 423, in main
    raise RuntimeError(message)
RuntimeError: test_cpp_extensions failed!
```
`_ZN3c105ErrorC1ENS_14SourceLocationERKSs` demangles to `c10::Error::Error(c10::SourceLocation, std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)`
