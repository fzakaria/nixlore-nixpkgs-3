From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iodine: 0.8.0 -> 0.9.1
Date: Thu, 17 Dec 2026 22:38:53 +0000
Message-ID: <598749.c7823444788@nixpkgs.nixlore.dev>
In-Reply-To: <598749@nixpkgs.nixlore.dev>
References: <598749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598749#issuecomment-7823444788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223853.KZdgH46u7398lwyQo274WayOHVgxdErBzeNakdEm284@z>

```
[056](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/50168417499/job/154709790269#step:6:1058)
  iodine>  5/12 iodine:common           FAIL            0.01s   exit status 1
  iodine> >>> ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MESON_TEST_ITERATION=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=243 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/test_common
  iodine>  ✀
  iodine> Running suite(s): common
  iodine> 75%: Checks: 12, Failures: 3, Errors: 0
  iodine> ../tests/common.c:209:F:Common:test_parse_format_ipv4:0: Assertion 'get_addr(host, 53, 2, 0, &addr, &addrlen) == 0' failed: get_addr(host, 53, 2, 0, &addr, &addrlen) == -1, 0 == 0
  iodine> ../tests/common.c:229:F:Common:test_parse_format_ipv4_listen_all:0: Assertion 'get_addr(host, 53, 2, 0, &addr, &addrlen) == 0' failed: get_addr(host, 53, 2, 0, &addr, &addrlen) == -1, 0 == 0
  iodine> ../tests/common.c:279:F:Common:test_parse_format_ipv4_mapped_ipv6:0: Assertion 'get_addr(v4mapped, 53, 10, 0, &addr, &addrlen) == 0' failed: get_addr(v4mapped, 53, 10, 0, &addr, &addrlen) == -1, 0 == 0
  iodine> 
  iodine>
```
