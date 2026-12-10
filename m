From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 10 Dec 2026 16:20:27 +0000
Message-ID: <596488.c7592626869@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7592626869
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210162027.IGU2QuW3ydr4PHpZC3nSt4pxLCPjAUtsID0BVaPFbXk@z>

> ```
> 0024:err:seh:NtRaiseException Unhandled exception code c000001d flags 0 addr 0x6f45747ecd14
> ```
>
> I’m also able to reproduce this error using TweakPNG from https://entropymine.com/jason/tweakpng/.

@reckenrode bug caused by https://github.com/FEX-Emu/FEX/pull/6189

can you try this patch?
```
diff --git a/Source/Common/HostFeatures.h b/Source/Common/HostFeatures.h
--- a/Source/Common/HostFeatures.h
+++ b/Source/Common/HostFeatures.h
@@ -672,6 +672,7 @@ public:
 
   MIDRReg MIDR;
   SVEVLReg SVEVL;
+  uint64_t CTRReg {};
 
   static_assert(FEXCore::ToUnderlying(Feature::MAX) < 128);
   static_assert((FEXCore::ToUnderlying(Feature::MAX) / (sizeof(uint64_t) * 8)) == 1);
@@ -697,8 +698,9 @@ public:
   }
 
   FEXCore::CPUID::ARMFeatureRegisters GetCPUIDFeatureRegisters() const {
-    uint64_t CTR = 0;
-#if defined(ARCHITECTURE_arm64) && !defined(VIXL_SIMULATOR)
+    uint64_t CTR = CTRReg;
+    // On Windows, CTR_EL0 comes from the registry instead: macOS traps EL0 reads of it
+#if defined(ARCHITECTURE_arm64) && !defined(VIXL_SIMULATOR) && !defined(_WIN32)
     __asm volatile("mrs %[ctr], ctr_el0" : [ctr] "=r"(CTR));
 #endif
 
diff --git a/Source/Windows/Common/CPUFeatures.cpp b/Source/Windows/Common/CPUFeatures.cpp
--- a/Source/Windows/Common/CPUFeatures.cpp
+++ b/Source/Windows/Common/CPUFeatures.cpp
@@ -60,6 +60,7 @@ public:
     ZFR0.SetReg(ReadRegU64(Key, "CP 4024"));
     SMFR0.SetReg(ReadRegU64(Key, "CP 4025"));
     DCZID.SetReg(Get_DCZID_EL0());
+    CTRReg = ReadRegU64(Key, "CP 5801");
     FillFeatureFlags();
   }
 };
```
