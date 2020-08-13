From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 13 Aug 2020 03:32:15 +0000
Message-ID: <76484.c673231152@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-673231152
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully built Firefox v79 with LTO using lld and clang from `llvmPackages_10` (i.e., `stdenv = super.overrideCC super.stdenv super.llvmPackages_10.lldClang;`) with some hardships of course.

The change in performance was a ~15% percent increase compared to the default `firefox` build under the Speedometer 2.0 benchmark. Note this is not a comparison to `firefox-bin`. As well as compared to the `firefox` build I patched in `sndio` support and had some extra configureFlags set such as `--enable-rust-simd`, etc., so your mileage may vary and this is a far from scientific result.

Some peculiar things likely due to using lld as the linker was the binaries produced by `firefox-unwrapped` had missing libraries, namely libunwind.so.1. I was able to fix this by using `patchelf --replace-needed` as well as setting `doInstallCheck = false`. The reason why `doInstallCheck` had to be set to `false` was because of the following error:

```
XPCOMGlueLoad error for file /nix/store/h7m3nb7i0l2a2qr954dcnwydjyxvfl9n-firefox-unwrapped-79.0/lib/firefox/libxul.so:
/nix/store/h7m3nb7i0l2a2qr954dcnwydjyxvfl9n-firefox-unwrapped-79.0/lib/firefox/libxul.so: undefined symbol: _ZN7mozilla11SandboxInfo10sSingletonE
Couldn't load XPCOM.
```

This was fixed by in the firefox wrapper setting `libs = "${self.firefox.passthru.unwrapped}/lib/firefox:" + oldAttrs.libs;` so the produced shell script exec's firefox works. Though directly launching the `firefox-unwrapped` variant does not. You can of course set `LD_LIBRARY_PATH` manually to `$out/lib/firefox` make it find the libraries.

I should mention this was all done in an overlay.
