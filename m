From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 02 Sep 2019 14:46:19 +0000
Message-ID: <65041.c527172912@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-527172912
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has anyone except me tried building this on a Mac?
as @stites knows, I have been trying to do this for some time now, and I am running into a weird `BUS ERROR` during testing:
```
installing
/private/tmp/nix-build-python3.7-pytorch-1.2.0.drv-0/source/dist /private/tmp/nix-build-python3.7-pytorch-1.2.0.drv-0/source
Processing ./torch-1.2.0-cp37-cp37m-macosx_10_6_x86_64.whl
Requirement already satisfied: numpy in /nix/store/abg287i2kz8pl2bwaxi3p0b2jns2mh0z-python3.7-numpy-1.16.4/lib/python3.7/site-packages (from torch==1.2.0) (1.16.4)
Installing collected packages: torch
  WARNING: The scripts convert-caffe2-to-onnx and convert-onnx-to-caffe2 are installed in '/nix/store/ziwprknr7vdmny0v75frqn2bip8ga86c-python3.7-pytorch-1.2.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed torch-1.2.0
/private/tmp/nix-build-python3.7-pytorch-1.2.0.drv-0/source
post-installation fixup
strip is /nix/store/p20s2ajhyhq6lbjsdyywsnvz3xf41jz8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ziwprknr7vdmny0v75frqn2bip8ga86c-python3.7-pytorch-1.2.0/lib  /nix/store/ziwprknr7vdmny0v75frqn2bip8ga86c-python3.7-pytorch-1.2.0/bin
patching script interpreter paths in /nix/store/ziwprknr7vdmny0v75frqn2bip8ga86c-python3.7-pytorch-1.2.0
strip is /nix/store/p20s2ajhyhq6lbjsdyywsnvz3xf41jz8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqq4a2k299d9438a5s8kmd7crijp067f-python3.7-pytorch-1.2.0-dev/lib
patching script interpreter paths in /nix/store/dqq4a2k299d9438a5s8kmd7crijp067f-python3.7-pytorch-1.2.0-dev
Rewriting #!/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4/bin/python3.7 to #!/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4
wrapping `/nix/store/ziwprknr7vdmny0v75frqn2bip8ga86c-python3.7-pytorch-1.2.0/bin/convert-onnx-to-caffe2'...
Rewriting #!/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4/bin/python3.7 to #!/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4
wrapping `/nix/store/ziwprknr7vdmny0v75frqn2bip8ga86c-python3.7-pytorch-1.2.0/bin/convert-caffe2-to-onnx'...
running install tests
which: no nvcc in (/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4/bin:/nix/store/5xwxbx9x1qpq915lmckng0zpb1pibjna-python3.7-setuptools-41.0.1/bin:/nix/store/5q643j406qz5pw91z9issdz6my6z3l6w-cmake-3.14.5/bin:/nix/store/r472wqcxsjnqa11zbppv8d5k35mjgg5v-ps-1003.1-2008/bin:/nix/store/l456a4mysf3w09bxchlkr2dfvv2hcr6h-utillinux-1003.1-2008/bin:/nix/store/c9aigfc62hhrr3q50ljqb3ygxpnaspfh-which-2.21/bin:/nix/store/8dlwcy977l8f5hdrp200msbcl9splk2i-ninja-1.9.0/bin:/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4/bin:/nix/store/jpz50r651swbx7a52cmng33abr3av1zs-python3.7-coverage-4.5.3/bin:/nix/store/b8i7jqbkq80h6v03pnnkpihiq72iplwq-clang-wrapper-7.1.0/bin:/nix/store/ras7jmv01fx5hp9mh7scw89kxq6d8924-clang-7.1.0/bin:/nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin:/nix/store/vswhav2wmqh6n4jyzdz4lk9vby0f79s3-cctools-binutils-darwin-wrapper/bin:/nix/store/p20s2ajhyhq6lbjsdyywsnvz3xf41jz8-cctools-binutils-darwin/bin:/nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin:/nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin:/nix/store/rxixrzs2dy4mfbdmfwsdlxb3jsj3v2wh-findutils-4.6.0/bin:/nix/store/slxcxsyiwfk4k4idrbimn8jdkslz58bw-diffutils-3.7/bin:/nix/store/pqymlpk8x9v1x0npihdirwdhpka22wg3-gnused-4.7/bin:/nix/store/a29kay3kihqmbrbbi8p4k7czqndhy7k7-gnugrep-3.3/bin:/nix/store/01z1qqb7dfg4zmhjvqa2g0l8nljrdgra-gawk-4.2.1/bin:/nix/store/bg14c53hbjflyayhxvbcfnh1pr3i6ayr-gnutar-1.32/bin:/nix/store/39falx182l6ic8b0rgpbwpdx4rqy58r2-gzip-1.10/bin:/nix/store/92ayg3wls7ybzwqa17dqq4ql205fbfbv-bzip2-1.0.6.0.1-bin/bin:/nix/store/4apn9wp828hyv3swhnm0138ixax396j4-gnumake-4.2.1/bin:/nix/store/highf3xj3l96kyshbr4qvf80a09m6lj8-bash-4.4-p23/bin:/nix/store/d5vqqpbz1bx6v29aj7z9lzln1mxixqhd-patch-2.7.6/bin:/nix/store/nqq6414r29ma3flfl1n03gjcyc4dvs7r-xz-5.2.4-bin/bin)
Test executor: ['/nix/store/7viby29hablyzyqz6ff8r71wdyp1rzis-python3-3.7.4/bin/python']
Running test_autograd ... [2019-09-02 15:33:47.912057]
...................................................................................s..............s.............../torch/csrc/autograd/python_function.cpp:638: UserWarning: Legacy autograd function with non-static forward method is deprecated and will be removed in 1.3. Please use new-style autograd function with static forward method. (Example: https://pytorch.org/docs/stable/autograd.html#torch.autograd.Function)
  "(Example: https://pytorch.org/docs/stable/autograd.html#torch.autograd.Function)");
..........s.............................................Traceback (most recent call last):
  File "test/run_test.py", line 408, in <module>
    main()
  File "test/run_test.py", line 400, in main
    raise RuntimeError(message)
RuntimeError: test_autograd failed! Received signal: SIGBUS
builder for '/nix/store/vmjmm3588z26m5d4h3h1qb9rgffin94p-python3.7-pytorch-1.2.0.drv' failed with exit code 1
```
