From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 61.0.3163.100 -> 62.0.3202.62
Date: Fri, 20 Oct 2017 20:06:25 +0000
Message-ID: <30603.c338309538@nixpkgs.nixlore.dev>
In-Reply-To: <30603@nixpkgs.nixlore.dev>
References: <30603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30603#issuecomment-338309538
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've uploaded new version of the commit. Dev version still won't build, it raises these error:
```
[69/363] g++ -MMD -MF base/metrics/histogram_samples.o.d  -I/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/out_bootstrap/gen -I/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9 -DNO_TCMALLOC -
D__STDC_FORMAT_MACROS -O2 -g0 -D_FILE_OFFSET_BITS=64 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -pthread -pipe -fno-exceptions -std=c++14 -Wno-c++11-narrowing -c /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.
0.3239.9/base/metrics/histogram_samples.cc -o base/metrics/histogram_samples.o
FAILED: base/metrics/histogram_samples.o
g++ -MMD -MF base/metrics/histogram_samples.o.d  -I/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/out_bootstrap/gen -I/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9 -DNO_TCMALLOC -D__STDC_F
ORMAT_MACROS -O2 -g0 -D_FILE_OFFSET_BITS=64 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -pthread -pipe -fno-exceptions -std=c++14 -Wno-c++11-narrowing -c /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/
base/metrics/histogram_samples.cc -o base/metrics/histogram_samples.o
In file included from /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math.h:13:0,
                 from /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/safe_math.h:8,
                 from /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/time/time.h:63,
                 from /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/metrics/histogram_base.h:20,
                 from /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/metrics/histogram_samples.h:16,
                 from /tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/metrics/histogram_samples.cc:5:
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math_impl.h: In instantiation of 'static constexpr bool base::internal::CheckedSubOp<T, U, typename std::enable_if<(std::is_integral<_Tp
>::value && std::is_integral<_Tp2>::value)>::type>::Do(T, U, V*) [with V = short unsigned int; T = short unsigned int; U = short unsigned int]':
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math.h:245:29:   required from 'constexpr base::internal::CheckedNumeric<T>& base::internal::CheckedNumeric<T>::MathOp(R) [with M = base
::internal::CheckedSubOp; R = short unsigned int; T = short unsigned int]'
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math.h:340:1:   required from 'constexpr base::internal::CheckedNumeric<T>& base::internal::CheckedNumeric<T>::operator-=(R) [with Src =
 short unsigned int; T = short unsigned int]'
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/metrics/histogram_samples.cc:145:20:   required from here
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math_impl.h:130:15: error: uninitialized variable 'presult' in 'constexpr' function
     Promotion presult;
               ^~~~~~~
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math_impl.h: In instantiation of 'static constexpr bool base::internal::CheckedAddOp<T, U, typename std::enable_if<(std::is_integral<_Tp
>::value && std::is_integral<_Tp2>::value)>::type>::Do(T, U, V*) [with V = short unsigned int; T = short unsigned int; U = short unsigned int]':
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math.h:245:29:   required from 'constexpr base::internal::CheckedNumeric<T>& base::internal::CheckedNumeric<T>::MathOp(R) [with M = base
::internal::CheckedAddOp; R = short unsigned int; T = short unsigned int]'
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math.h:339:1:   required from 'constexpr base::internal::CheckedNumeric<T>& base::internal::CheckedNumeric<T>::operator+=(R) [with Src =
 short unsigned int; T = short unsigned int]'
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/metrics/histogram_samples.cc:147:20:   required from here
/tmp/nix-build-chromium-63.0.3239.9.drv-0/chromium-63.0.3239.9/base/numerics/checked_math_impl.h:70:15: error: uninitialized variable 'presult' in 'constexpr' function
     Promotion presult;
               ^~~~~~~
cc1plus: warning: unrecognized command line option '-Wno-c++11-narrowing'
```
I guess I'll need to investigate further.
