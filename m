From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Mon, 07 Dec 2026 14:30:38 +0000
Message-ID: <598316.c7485212269@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7485212269
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207143038.L-pgPJZhYxMfIZ2lLOPffcu-DPU8HlVkQ5cBLN5RTgY@z>

> I am against unconditional switch to llvm-mingw for x86_64-linux. Better put that change behind the flag, to allow install both builds side by side, and test well.

Just to confirm how this could work:
- Keep `mingwSupport` as-is; but
- Add `llvmSupport`, which will cause Wine’s PE DLLs to be cross-compiled with LLVM instead of GCC when `mingwSupport` is enabled and do nothing otherwise; and
- Make aarch64 (both -linux and -darwin) require `mingwSupport` and `llvmSupport` be enabled.

Breaking it down in a table:
|Platform|`mingwSupport`|`llvmSupport`|
|--------|--------------|-------------|
|aarch64-darwin|Required|Required|
|aarch64-linux|Required|Required|
|x86_64-linux|Optional (Default enabled)|Optional (Default disabled)|

This would maintain the current defaults, but x86_64-linux users and maintainers could opt to use LLVM in place of GCC for testing or general usage.
