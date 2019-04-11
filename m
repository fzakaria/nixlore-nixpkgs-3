From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpl: init at 2.3
Date: Thu, 11 Apr 2019 08:22:10 +0000
Message-ID: <59281.c482017684@nixpkgs.nixlore.dev>
In-Reply-To: <59281@nixpkgs.nixlore.dev>
References: <59281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59281#issuecomment-482017684
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression itself seems fine, however I'd like to test this a little bit before merging.

When running `./result/bin/xhpl`, it segfaults immediately with the following error:
```
HPL ERROR from process # 0, on line 299 of function HPL_pdinfo:
>>> cannot open file HPL.dat <<<

[hauptschuhle:20276] *** Process received signal ***
[hauptschuhle:20276] Signal: Segmentation fault (11)
[hauptschuhle:20276] Signal code: Address not mapped (1)
[hauptschuhle:20276] Failing at address: (nil)
[hauptschuhle:20276] [ 0] /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6(+0x35c50)[0x7f070e4c7c50]
[hauptschuhle:20276] [ 1] /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6(fclose+0x4)[0x7f070e4fedf4]
[hauptschuhle:20276] [ 2] ./result/bin/xhpl[0x404f22]
[hauptschuhle:20276] [ 3] ./result/bin/xhpl[0x40247c]
[hauptschuhle:20276] [ 4] /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6(__libc_start_main+0xee)[0x7f070e4b4b8e]
[hauptschuhle:20276] [ 5] ./result/bin/xhpl[0x402bda]
[hauptschuhle:20276] *** End of error message ***
[1]    20276 segmentation fault  ./result/bin/xhpl
```
When moving `./result/share/hpl/HPL.dat` to the current working directory and run `./result/bin/xhpl`, I get the following errors:
```
HPL ERROR from process # 0, on line 419 of function HPL_pdinfo:
>>> Need at least 4 processes for these tests <<<

HPL ERROR from process # 0, on line 621 of function HPL_pdinfo:
>>> Illegal input in file HPL.dat. Exiting ... <<<
```
