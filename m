From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Thu, 08 Nov 2018 06:10:12 +0000
Message-ID: <49894.c436884363@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-436884363
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little more info, where I build the expression that uses the `stdenv` line from above:

```
[nix-shell:~/dfinity/dev]$ nix-build --arg v8 true -A wasm-c-api.stdenv
/nix/store/2x04dwcqpd2xlqq23xdh2p691niykjwz-stdenv-linux

[nix-shell:~/dfinity/dev]$ nix-store -q --references result
/nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh
/nix/store/2x6iv4zw7d3if9i549kaw0y91g8d39iy-patchelf-0.9
/nix/store/3530yjs5jpm2qic5f0n8kdr25kmd1ncs-xz-5.2.4-bin
/nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1
/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30
/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper
/nix/store/6v3y7s4q4wd16hsw393gjpxvcf9159bv-patch-shebangs.sh
/nix/store/81ikflgpwzgjk8b5vmvg9gaw9mbkc86k-compress-man-pages.sh
/nix/store/9ny6szla9dg61jv8q22qbnqsz37465n0-multiple-outputs.sh
/nix/store/a92kz10cwkpa91k5239inl3fd61zp5dh-move-lib64.sh
/nix/store/biyl7z0380bq3xzahv1yxzcikck0j7nb-patch-2.7.6
/nix/store/fabhw7nzi5ij0ff3dljxnfnldgzrcqgv-gnumake-4.2.1
/nix/store/gkzw2a5lygmjn7bxnj4sjr79ybg8ln47-gzip-1.9
/nix/store/h1z344s6hy8pj4qddnpkia8xwjbky48j-gawk-4.2.1
/nix/store/hjaa4gvr4hhhacy33l69cxk182jw36sv-diffutils-3.6
/nix/store/jw961avfhaq38h828wnawqsqniasqfwz-strip.sh
/nix/store/l2i9gmhz0rsi91mz4pvvvnvzkvi5wl6b-bzip2-1.0.6.0.1-bin
/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh
/nix/store/mqbgca1svm5ncd3i3ih6w62v2hknmhvq-audit-tmpdir.sh
/nix/store/wvz8gp7bhwp572jy2w1n48n1rn8wdrw3-paxctl-0.9
/nix/store/y6lkznrphrb5q914my4cah6cnjcc7czw-findutils-4.6.0
/nix/store/y9nwn094yhwkg11pdl1w3427lyk9nvg3-gnutar-1.30
/nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-move-sbin.sh
/nix/store/zj5pg6bcab6b5wllj87bmws432gh4sm6-gnused-4.5

[nix-shell:~/dfinity/dev]$ find /nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/orig-libc
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/libc-cflags
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/dynamic-linker
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/add-flags.sh
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/add-hardening.sh
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/setup-hook
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/utils.bash
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/orig-cc
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/propagated-build-inputs
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/orig-libc-dev
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/cc-ldflags
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/nix-support/cc-cflags
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/c++
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/cpp
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/g++
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/ld.bfd
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/cc
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/ld
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/as
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/ld.gold
/nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/gcc

[nix-shell:~/dfinity/dev]$ tail -10 /nix/store/61xwdnnwiw0qx470ak87f5vfcr1dcl9b-ccache-links-wrapper/bin/cc
    echo "extra flags after to /nix/store/8i12vc8dxhk2y95hj6y8dj21w6f0a7ik-ccache-links/bin/gcc:" >&2
    printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
fi

PATH="$path_backup"
# Old bash workaround, see above.
exec /nix/store/8i12vc8dxhk2y95hj6y8dj21w6f0a7ik-ccache-links/bin/gcc \
    ${extraBefore+"${extraBefore[@]}"} \
    ${params+"${params[@]}"} \
    ${extraAfter+"${extraAfter[@]}"}
```
