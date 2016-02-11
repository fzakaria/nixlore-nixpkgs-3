From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi: LD_LIBRARY_PATH hack for embedded libsnappyjava.so, fixes #12897
Date: Thu, 11 Feb 2016 18:13:41 +0000
Message-ID: <12941.c182985187@nixpkgs.nixlore.dev>
In-Reply-To: <12941@nixpkgs.nixlore.dev>
References: <12941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12941#issuecomment-182985187
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lgtm
On Thu, Feb 11, 2016 at 9:06 AM Eric Litak notifications@github.com wrote:

> The unifi package is not FOSS and installed from a zip of binaries. Within
> that zip are many jars; within one (and possibly others) are .so files
> dynamically linked for traditional LHS filesystems. One particular jar/so
> combination (snappy-java-1.0.5.jar:
> org/xerial/snappy/native/Linux/amd64/libsnappyjava.so) causes adoption of
> gateway-type devices, because the backend relies on extracting to /tmp and
> using this .so file.
> 
> This fix addresses the issue by simply adding an appropriate
> LD_LIBRARY_PATH value to the service's environment. I've reproduced issue
> #12897 https://github.com/NixOS/nixpkgs/issues/12897 and tested that
> this fixes it.
> 
> For consideration: Should LD_LIBRARY_PATH be set to
> "${cc.cc}/lib:${cc.libc}/lib" or is "${cc.cc}/lib" enough? In the case of
> libsnappyjava.so, the libc deps seem to get resolved just fine on their own:
> 
> $ ldd /tmp/snappy-1.0.5-libsnappyjava.so
>         linux-vdso.so.1 (0x00007ffff83f4000)
>         libstdc++.so.6 => not found
>         libm.so.6 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libm.so.6 (0x00007f96cd841000)
>         libc.so.6 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libc.so.6 (0x00007f96cd4a1000)
>         /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00005636691f7000)
> 
> ---
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/12941
> Commit Summary
> - unifi: LD_LIBRARY_PATH hack for embedded libsnappyjava.so
> 
> File Changes
> - _M_ nixos/modules/services/networking/unifi.nix
>   https://github.com/NixOS/nixpkgs/pull/12941/files#diff-0 (2)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/12941.patch
> - https://github.com/NixOS/nixpkgs/pull/12941.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12941.
