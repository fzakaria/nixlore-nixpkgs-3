From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Tue, 02 Jul 2019 15:04:38 +0000
Message-ID: <63843.rc299532166@nixpkgs.nixlore.dev>
In-Reply-To: <63843.rc298251241@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.rc298251241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r299532166
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    # Fix xkeyboard config path for Qt
> +    for path in mathematica Mathematica; do
> +      sed -i -e "2iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"\n" $path
> +    done
> +  '';
> +
> +  preFixup = ''

An error like this with `patchelf` 0.9:

```
$ /nix/store/s7p0wfbdfbq307zgifhnh6w8sfjvy64y-patchelf-0.9/bin/patchelf --set-interpreter /nix/store/avr2x43njlq4kyb1a9zgrh6fih5fq4si-glibc-2.27/lib/ld-linux-x86-64.so.2 --debug /nix/store/b6zk8in4n340qvmrs54jan0pbgzfqygs-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/SemanticImport/Binaries/Linux-x86-64/server
patching ELF file `/nix/store/b6zk8in4n340qvmrs54jan0pbgzfqygs-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/SemanticImport/Binaries/Linux-x86-64/server'
Kernel page size is 4096 bytes
replacing section `.interp' with size 80
this is an executable
using replaced section `.interp'
last replaced is 3
looking at section `.tbss'
replacing section `.tbss' which is in the way
looking at section `.note.go.buildid'
replacing section `.note.go.buildid' which is in the way
looking at section `.interp'
first reserved offset/addr is 0x1000/0x401000
first page is 0x400000
needed space is 768
clearing first 3472 bytes
cannot find section .tbss
$ echo $?
1
```

Replacing `patchelf` to 0.10 resolves the above issue.
