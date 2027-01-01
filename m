From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler: use-after-free in SPIR-V translator crashes OpenCL kernel compilation
Date: Fri, 01 Jan 2027 03:08:02 +0000
Message-ID: <583806.c8271772523@nixpkgs.nixlore.dev>
In-Reply-To: <583806@nixpkgs.nixlore.dev>
References: <583806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583806#issuecomment-8271772523
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as resolved:

- `intel-graphics-compiler` moved to LLVM 22.1.8 in #583509.
- `intel-compute-runtime-legacy1` applies the upstream fix in #583861.

Upstream also backported the fix to `llvm_release_150`, `llvm_release_160` (included in `v16.0.32`), and `llvm_release_170` in KhronosGroup/SPIRV-LLVM-Translator#4151.

This comment was drafted with Antigravity (Gemini).
