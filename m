From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove rustc's dependency on LLVM 5 on Darwin.
Date: Sun, 31 May 2020 20:01:58 +0000
Message-ID: <87443.c636521286@nixpkgs.nixlore.dev>
In-Reply-To: <87443@nixpkgs.nixlore.dev>
References: <87443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87443#issuecomment-636521286
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to that, on Linux, rustc also depends on `gcc-unwrapped`:

```
$ nix why-depends nixpkgs.rustc nixpkgs.gcc-unwrapped
/nix/store/ji43wzf73rbcwlmar0zvfqfr8wb4arc9-rustc-1.42.0[0m
╚═══lib/librustc_driver-f5aad44b88c1e003.so: …race_initialize.cold./nix/store/25g1sxj2fpyfrwfa3vzcplqbi2xnvjhw[0m-gcc-9.3.0/lib/gcc/x86_64-unknow…
    => /nix/store/25g1sxj2fpyfrwfa3vzcplqbi2xnvjhw-gcc-9.3.0[0m
```
