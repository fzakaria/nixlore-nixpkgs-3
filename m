From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 00:24:25 +0000
Message-ID: <83247.c608890268@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-608890268
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered firefox build failures both in master and while building https://github.com/NixOS/nixpkgs/pull/84211, so I'm fairly confident this is a regression introduced by the bump of `rust-cbindgen`:
```
free(): invalid pointer
In file included from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Latin1.h:17,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/TextUtils.h:13,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Utf8.h:19,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/RecordReplay.h:16,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Atomics.h:22,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/nsISupportsImpl.h:24,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/nsISupportsUtils.h:14,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/nsISupports.h:79,
                 from /build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/nsIEventTarget.h:10,
                 from /build/firefox-74.0.1/xpcom/base/MemoryTelemetry.h:12,
                 from /build/firefox-74.0.1/xpcom/base/MemoryTelemetry.cpp:7,
                 from Unified_cpp_xpcom_base1.cpp:2:
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Tuple.h: In instantiation of 'struct mozilla::detail::TupleImpl<5, long unsigned int, long unsigned int, long unsigned int, long unsigned int, bool, bool, mozilla::dom::UserActivation::State, bool, RefPtr<mozilla::dom::FeaturePolicy>, unsigned int, nsID, bool, bool, bool, mozilla::dom::GVAutoplayRequestStatus, mozilla::dom::GVAutoplayRequestStatus, float, mozilla::dom::OrientationType>':
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Tuple.h:114:8:   recursively required from 'struct mozilla::detail::TupleImpl<1, bool, bool, nsILoadInfo::CrossOriginEmbedderPolicy, nsILoadInfo::CrossOriginOpenerPolicy, long unsigned int, long unsigned int, long unsigned int, long unsigned int, bool, bool, mozilla::dom::UserActivation::State, bool, RefPtr<mozilla::dom::FeaturePolicy>, unsigned int, nsID, bool, bool, bool, mozilla::dom::GVAutoplayRequestSta>
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Tuple.h:114:8:   required from 'struct mozilla::detail::TupleImpl<0, nsTString<char16_t>, bool, bool, nsILoadInfo::CrossOriginEmbedderPolicy, nsILoadInfo::CrossOriginOpenerPolicy, long unsigned int, long unsigned int, long unsigned int, long unsigned int, bool, bool, mozilla::dom::UserActivation::State, bool, RefPtr<mozilla::dom::FeaturePolicy>, unsigned int, nsID, bool, bool, bool, mozilla::dom::GVAutoplayR>
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Tuple.h:224:7:   required from 'class mozilla::Tuple<nsTString<char16_t>, bool, bool, nsILoadInfo::CrossOriginEmbedderPolicy, nsILoadInfo::CrossOriginOpenerPolicy, long unsigned int, long unsigned int, long unsigned int, long unsigned int, bool, bool, mozilla::dom::UserActivation::State, bool, RefPtr<mozilla::dom::FeaturePolicy>, unsigned int, nsID, bool, bool, bool, mozilla::dom::GVAutoplayRequestStatus, mo>
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/dom/SyncedContext.h:162:14:   required from 'struct mozilla::dom::syncedcontext::FieldStorage<void, nsTString<char16_t>, bool, bool, nsILoadInfo::CrossOriginEmbedderPolicy, nsILoadInfo::CrossOriginOpenerPolicy, long unsigned int, long unsigned int, long unsigned int, long unsigned int, bool, bool, mozilla::dom::UserActivation::State, bool, RefPtr<mozilla::dom::FeaturePolicy>, unsigned int, nsID, bool, bool, >
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/dom/BrowsingContext.h:128:3:   required from here
/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/dist/include/mozilla/Tuple.h:114:8: internal compiler error: Aborted
  114 | struct TupleImpl<Index, HeadT, TailT...>
      |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
make[3]: *** [/build/firefox-74.0.1/config/rules.mk:729: Unified_cpp_xpcom_base1.o] Error 1
make[3]: Leaving directory '/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/xpcom/base'
make[2]: *** [/build/firefox-74.0.1/config/recurse.mk:74: xpcom/base/target-objects] Error 2
make[3]: Leaving directory '/build/firefox-74.0.1/obj-x86_64-pc-linux-gnu/netwerk/cache2'
```
[Full log (xz compressed)](https://github.com/NixOS/nixpkgs/files/4430474/askh6bmas2z87vza5qr7a27qvs7l1p2v-firefox-unwrapped-74.0.1.drv.log)

I pushed a revert in 09dde57e93d.
