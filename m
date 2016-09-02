From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers does not build with kernel 4.6
Date: Fri, 02 Sep 2016 01:33:39 +0000
Message-ID: <18202.c244260494@nixpkgs.nixlore.dev>
In-Reply-To: <18202@nixpkgs.nixlore.dev>
References: <18202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18202#issuecomment-244260494
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiler output:

```
/tmp/nix-build-ati-drivers-15.12-4.6.7.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:3245:11: error: too many arguments to function 'get_user_pages'
     ret = get_user_pages(current, current->mm, vaddr, page_cnt, 0, 0, (struct page **)page_list, NULL);
           ^
In file included from /nix/store/jkp1xn8ma57pi0jzfblf4fmfi9nbbjlp-linux-4.6.7-dev/lib/modules/4.6.7/source/include/linux/scatterlist.h:7:0,
                 from /nix/store/jkp1xn8ma57pi0jzfblf4fmfi9nbbjlp-linux-4.6.7-dev/lib/modules/4.6.7/source/include/linux/dmapool.h:14,
                 from /nix/store/jkp1xn8ma57pi0jzfblf4fmfi9nbbjlp-linux-4.6.7-dev/lib/modules/4.6.7/source/include/linux/pci.h:1242,
                 from /tmp/nix-build-ati-drivers-15.12-4.6.7.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:119:
/nix/store/jkp1xn8ma57pi0jzfblf4fmfi9nbbjlp-linux-4.6.7-dev/lib/modules/4.6.7/source/include/linux/mm.h:1266:6: note: declared here
 long get_user_pages(unsigned long start, unsigned long nr_pages,
      ^
/tmp/nix-build-ati-drivers-15.12-4.6.7.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c: In function 'KCL_UnlockUserPages':
/tmp/nix-build-ati-drivers-15.12-4.6.7.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:3256:9: error: implicit declaration of function 'page_cache_release' [-Werror=implicit-function-declaration]
         page_cache_release((struct page*)page_list[i]);
         ^
```
