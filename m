From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 61.0.3163.100 -> 62.0.3202.62
Date: Fri, 20 Oct 2017 23:05:44 +0000
Message-ID: <30603.c338341924@nixpkgs.nixlore.dev>
In-Reply-To: <30603@nixpkgs.nixlore.dev>
References: <30603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30603#issuecomment-338341924
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a fix for it at https://chromium-review.googlesource.com/c/chromium/src/+/730709 - it seems to be good on review.

Now it fails with
```
[363/363] g++ -pthread -o gn -Wl,--start-group tools/gn/gn_main.o libevent.a base.a xdg_user_dirs.a gn_lib.a dynamic_annotations.a -Wl,--end-group -lrt -latomic
Building gn manually in a temporary directory for bootstrapping...
ERROR Unresolved dependencies.
//third_party:freetype_harfbuzz(//build/toolchain/linux:x64)
  needs //third_party/harfbuzz-ng:harfbuzz_source(//build/toolchain/linux:x64)
//third_party/freetype:freetype_source(//build/toolchain/linux:x64)
  needs //third_party/harfbuzz-ng:harfbuzz_config(//build/toolchain/linux:x64)

builder for ‘/nix/store/7s1258zf68n0v8l5dxmr2sz464cl6vj5-chromium-63.0.3239.9.drv’ failed with exit code 1
```

Will dig further.
