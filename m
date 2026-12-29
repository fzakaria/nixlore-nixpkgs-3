From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 14:22:42 +0000
Message-ID: <596488.c8188597930@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8188597930
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142242.N3GvTzvJPDxll7jInt_ciTx6K0wRU2rrG1aIEeFtkM4@z>

It’s not a problem to have platform conditions. See, for example, DXVK, which supports both native and Windows builds using the same derivation. If it would make things easier for users, we could provide `passthru.dlls`. That would remove the need for users to know which MinGW cross-packages to use to build the DLLs.

One thing I would like to note about https://github.com/andre4ik3/nixpkgs/commit/3c2ae7e85b0c2a6df3339f89665e81cbfee49ab9 is we can use `llvmPackages` because LLVM 23 is the default now. It’s preferred not to pin the LLVM version unless it’s _required_ to build something (typically because the package links against libclang or libLLVM and doesn’t support the newer version).

> @reckenrode [FEX-Emu/FEX#6230](https://github.com/FEX-Emu/FEX/pull/6230) is merged but isn't in 2612.1, so it should land in 2701. I'd rather wait for that release than carry the patch in our derivation.

Typically, we’d carry the patch after submitting it upstream and apply it unconditionally. When upstream releases a new version, the patch will fail to apply and can be dropped. Applying it unconditionally is preferred because rryan-tm only tests x86_64-linux (and maintainers may not test other platforms before merging the update).

> Anyway, it depends on how does @reckenrode's https://github.com/NixOS/nixpkgs/pull/596152 want to import the packages

I’m not actually sure whether to do that now. It may be better for the DLLs to be made available to users via a module or other prefix-managing tool. We could provide a `passthru.dlls` to make that easier. The reason for my concern is https://github.com/NixOS/nixpkgs/issues/321334.

Because the timestamps never change, Wine will never update the DLLs in the prefix. If you created the prefix with FEX 2612, it won’t be upgraded once FEX is updated to 2701 unless and until you manually update it yourself. I manage a prefix in the store for my FFXIV package, but I assume most users aren’t doing that.

Regardless, it would be done independently because FEX also benefits aarch64-linux. It will let us, for example, to enable x86 and x86_64 in Wine’s NixOS tests on aarch64-linux.
