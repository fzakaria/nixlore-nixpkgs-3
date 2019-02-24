From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build LLVM-6 for Android
Date: Sun, 24 Feb 2019 00:12:12 +0000
Message-ID: <56156.c466716231@nixpkgs.nixlore.dev>
In-Reply-To: <56156@nixpkgs.nixlore.dev>
References: <56156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56156#issuecomment-466716231
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I dug a bit into this, and here is my theory: The test case contains this code:
```
; GCN-LABEL: {{^}}mbcnt_lo_known_bits:
; GCN: v_mbcnt_lo_u32_b32
; GCN-NOT: and
define i32 @mbcnt_lo_known_bits(i32 %x, i32 %y) #0 {
  %lo = call i32 @llvm.amdgcn.mbcnt.lo(i32 %x, i32 %y)
  %mask = and i32 %lo, 63
  ret i32 %mask
}
```
and it checks how this code is compiled, using `GCN`-assertions. In particular, the resulting assembly must not contain the string `and`.

But on android, it contains the string ` .amd_amdgpu_isa "amdgcn-unknown-linux-android-gfx601"` which happens to contain the substring `and`.

So it is an upstream bug with the test suite that gives false negatives when compiling for android. Judging from `git blame`, it was introduced by https://github.com/llvm-mirror/llvm/commit/12d09b0dedd50fdbdc1c5316373a014519420d10.

So disabling this particular test (either only when building for android, or simply general) might be a way forward. It seems simply deleting this file from `src` before building should do the job.
