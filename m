From: "brendan-hall" <brendan-hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Fri, 12 Oct 2018 11:23:47 +0000
Message-ID: <48193.rc224752664@nixpkgs.nixlore.dev>
In-Reply-To: <48193.rc224566414@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev> <48193.rc224566414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#discussion_r224752664
X-GitHub-Login: brendan-hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    PRELUDE_offset=$(expr 20 + $PRELUDE_offset)
> +
> +    PAYLOAD=$(dd if=$out/bin/now skip=$PAYLOAD_offset count=22 iflag=count_bytes,skip_bytes status=none)
> +    PRELUDE=$(dd if=$out/bin/now skip=$PRELUDE_offset count=22 iflag=count_bytes,skip_bytes status=none)
> +
> +    #TODO: calcuate required adjustment?
> +    PAYLOAD=$(expr 4096 + $PAYLOAD)
> +    PRELUDE=$(expr 4096 + $PRELUDE)

I found these numbers by experimentation, and looking at the file with xxd.

I did however just notice `patchelf --debug` which gives the following output:

```bash
$ patchelf --debug --set-interpreter /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/ld-linux-x86-64.so.2 ./now-test
patching ELF file `./now-test'
Kernel page size is 4096 bytes
replacing section `.interp' with size 80
this is an executable
using replaced section `.interp'
last replaced is 1
looking at section `.interp'
first reserved offset/addr is 0x254/0x400254
first page is 0x400000
needed space is 648
needed space is 704
needed pages is 1
changing alignment of program header 2 from 2097152 to 4096
changing alignment of program header 3 from 2097152 to 4096
clearing first 4068 bytes
rewriting section `.interp' from offset 0x1238 (size 28) to offset 0x270 (size 80)
rewriting symbol table section 5
rewriting symbol table section 38
```
Does that give any insight as to how safe the patch is?
